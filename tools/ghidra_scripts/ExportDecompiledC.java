// Ghidra headless post-script: apply symbols.json metadata and export decompiled C.
// Args: <symbols.tsv> <output-dir>
// Generated TSV columns: kind \t addrHex \t name \t subsystem \t comment
// @category Bafang

import ghidra.app.decompiler.DecompileOptions;
import ghidra.app.decompiler.DecompileResults;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.CommentType;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionIterator;
import ghidra.program.model.listing.FunctionManager;
import ghidra.program.model.listing.Listing;
import ghidra.program.model.symbol.SourceType;
import ghidra.program.model.symbol.Symbol;
import ghidra.program.model.symbol.SymbolTable;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.io.Writer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class ExportDecompiledC extends GhidraScript {

    private static String sanitize(String s) {
        if (s == null) {
            return "";
        }
        return s.replace("\t", " ").replace("\r", " ").replace("\n", " ");
    }

    private static String hexAddr(Address a) {
        return String.format("0x%08X", a.getOffset());
    }

    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length < 2) {
            printerr("Usage: ExportDecompiledC.java <symbols.tsv> <output-dir>");
            return;
        }
        File tsvFile = new File(args[0]);
        File outDir = new File(args[1]);
        File bySubDir = new File(outDir, "by_subsystem");
        if (!outDir.exists() && !outDir.mkdirs()) {
            throw new RuntimeException("Cannot create output directory: " + outDir);
        }
        if (!bySubDir.exists() && !bySubDir.mkdirs()) {
            throw new RuntimeException("Cannot create subsystem directory: " + bySubDir);
        }

        Listing listing = currentProgram.getListing();
        SymbolTable symTable = currentProgram.getSymbolTable();
        FunctionManager fm = currentProgram.getFunctionManager();

        Map<Long, String> funcSubsystem = new HashMap<>();

        // --- Apply symbols & comments from TSV ---
        try (BufferedReader br = new BufferedReader(
                new InputStreamReader(new FileInputStream(tsvFile), "UTF-8"))) {
            String line;
            while ((line = br.readLine()) != null) {
                if (line.trim().isEmpty()) {
                    continue;
                }
                String[] parts = line.split("\t", -1);
                if (parts.length < 5) {
                    continue;
                }
                String kind = parts[0];
                long addrVal = Long.parseLong(parts[1].replaceFirst("^0[xX]", ""), 16);
                String name = parts[2];
                String subsystem = parts[3];
                String comment = parts[4];

                Address addr = toAddr(addrVal);
                if (kind.equals("F")) {
                    funcSubsystem.put(addrVal, subsystem);
                    Function f = fm.getFunctionAt(addr);
                    if (f == null) {
                        f = fm.getFunctionContaining(addr);
                        if (f != null && f.getEntryPoint().getOffset() != addrVal) {
                            f = null;
                        }
                    }
                    if (f == null) {
                        try {
                            f = createFunction(addr, name);
                        } catch (Exception e) {
                            // Fall through: Ghidra may refuse to create overlapping function.
                        }
                    }
                    if (f != null) {
                        try {
                            if (!f.getName().equals(name)) {
                                f.setName(name, SourceType.USER_DEFINED);
                            }
                        } catch (Exception e) {
                            // Name conflict with another symbol; keep existing name.
                        }
                        if (!comment.isEmpty()) {
                            listing.setComment(addr, CommentType.PLATE, sanitize(comment));
                        }
                    }
                } else {
                    // Global / table: ensure a readable label exists at the address.
                    boolean hasName = false;
                    for (Symbol s : symTable.getSymbols(addr)) {
                        if (s.getName().equals(name)) {
                            hasName = true;
                            break;
                        }
                    }
                    if (!hasName) {
                        try {
                            symTable.createLabel(addr, name, SourceType.USER_DEFINED);
                        } catch (Exception e) {
                            // Label collision; keep existing label.
                        }
                    }
                    if (!comment.isEmpty()) {
                        listing.setComment(addr, CommentType.EOL, sanitize(comment));
                    }
                }
            }
        }

        // --- Decompile every function ---
        DecompInterface ifc = new DecompInterface();
        DecompileOptions options = new DecompileOptions();
        ifc.setOptions(options);
        if (!ifc.openProgram(currentProgram)) {
            throw new RuntimeException("Decompiler failed to open program: " + ifc.getLastMessage());
        }

        List<Function> allFuncs = new ArrayList<>();
        FunctionIterator fit = fm.getFunctions(true);
        while (fit.hasNext()) {
            allFuncs.add(fit.next());
        }
        Collections.sort(allFuncs, new Comparator<Function>() {
            @Override
            public int compare(Function a, Function b) {
                return a.getEntryPoint().compareTo(b.getEntryPoint());
            }
        });

        Map<String, Writer> subWriters = new LinkedHashMap<>();
        Writer allWriter = new BufferedWriter(new OutputStreamWriter(
                new FileOutputStream(new File(outDir, "all_functions.c")), "UTF-8"));
        Writer statusWriter = new BufferedWriter(new OutputStreamWriter(
                new FileOutputStream(new File(outDir, "decompile_status.tsv")), "UTF-8"));

        allWriter.write("/* Decompiled C from Ghidra " + getGhidraVersion() + " for " + currentProgram.getName() + "\n");
        allWriter.write(" * Generated by tools/ghidra_scripts/ExportDecompiledC.java\n");
        allWriter.write(" * Symbols/metadata from symbols.json. Addresses are Thumb-2 absolute VAs.\n */\n\n");
        statusWriter.write("addr\tname\tsubsystem\tstatus\tlines\terror\n");

        int okCount = 0;
        int failCount = 0;
        int idx = 0;
        for (Function f : allFuncs) {
            idx++;
            if (monitor.isCancelled()) {
                break;
            }
            Address entry = f.getEntryPoint();
            long addrVal = entry.getOffset();
            String name = f.getName();
            String subsystem = funcSubsystem.get(addrVal);
            if (subsystem == null) {
                subsystem = "unlabeled";
            }
            String status;
            String error = "";
            String code = null;
            try {
                DecompileResults res = ifc.decompileFunction(f, 120, monitor);
                if (res != null && res.decompileCompleted()) {
                    code = res.getDecompiledFunction().getC();
                    status = "ok";
                } else {
                    status = "fail";
                    error = res == null ? "no result" : String.valueOf(res.getErrorMessage());
                }
            } catch (Exception e) {
                status = "fail";
                error = String.valueOf(e.getMessage());
            }

            int lines = 0;
            if (code != null) {
                lines = code.split("\n", -1).length;
                okCount++;

                String header = "/* =========================================================================\n"
                        + " * 0x" + String.format("%08X", addrVal) + "  " + name
                        + "  [" + subsystem + "]\n"
                        + " * size=" + f.getBody().getNumAddresses() + " bytes"
                        + (funcSubsystem.containsKey(addrVal) ? "" : "  (auto-discovered, not in symbols.json)")
                        + "\n"
                        + " * ========================================================================= */\n";
                String block = header + code + "\n\n";

                allWriter.write(block);

                Writer sw = subWriters.get(subsystem);
                if (sw == null) {
                    File sf = new File(bySubDir, subsystem + ".c");
                    sw = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(sf), "UTF-8"));
                    sw.write("/* Decompiled C: subsystem " + subsystem + " (" + currentProgram.getName() + ") */\n\n");
                    subWriters.put(subsystem, sw);
                }
                sw.write(block);
            } else {
                failCount++;
            }

            statusWriter.write(hexAddr(entry) + "\t" + sanitize(name) + "\t" + subsystem + "\t"
                    + status + "\t" + lines + "\t" + sanitize(error) + "\n");

            if (idx % 25 == 0) {
                println("Decompiled " + idx + " / " + allFuncs.size() + " functions");
            }
        }

        allWriter.close();
        for (Writer sw : subWriters.values()) {
            sw.close();
        }
        statusWriter.close();
        ifc.dispose();

        println("Done: " + allFuncs.size() + " functions, ok=" + okCount + ", fail=" + failCount);
    }
}
