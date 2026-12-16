# Apply symbols.json function/global/table labels and comments in Ghidra.
# Usage inside Ghidra Script Manager (after importing build/firmware.elf):
#   Select symbols.json when prompted, or place symbols.json next to this script's parent dir.
# @category Bafang

import json
import os
from ghidra.program.model.symbol import SourceType


def run():
    script_dir = os.path.dirname(sourceFile.getAbsolutePath())
    default_sym = os.path.join(os.path.dirname(script_dir), "symbols.json")
    sym_path = default_sym if os.path.exists(default_sym) else askFile("Select symbols.json", "Open").getAbsolutePath()

    with open(sym_path, "r") as f:
        symbols = json.load(f)

    sym_table = currentProgram.getSymbolTable()
    listing = currentProgram.getListing()
    fm = currentProgram.getFunctionManager()

    count = 0
    for addr_hex, info in symbols.get("functions", {}).items():
        addr = toAddr(int(addr_hex, 16))
        name = info["name"]
        func = fm.getFunctionAt(addr)
        if func is None:
            func = createFunction(addr, name)
        else:
            func.setName(name, SourceType.USER_DEFINED)
        if info.get("comment"):
            listing.setComment(addr, listing.PLATE_COMMENT, info["comment"])
        count += 1

    for section_key in ("globals", "tables"):
        for addr_hex, info in symbols.get(section_key, {}).items():
            addr = toAddr(int(addr_hex, 16))
            sym_table.createLabel(addr, info["name"], SourceType.USER_DEFINED)
            if info.get("comment"):
                listing.setComment(addr, listing.EOL_COMMENT, info["comment"])
            count += 1

    println("Applied %d symbols from %s" % (count, sym_path))


if __name__ == "__main__":
    run()
