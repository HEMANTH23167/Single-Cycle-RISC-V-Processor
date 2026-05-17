# ======================================================
# Superlint TCL for Verilog-2001 Single-Cycle RISC-V
# Compatible with older JasperGold
# ======================================================

check_superlint -init

analyze -v2k -f filelist.f

elaborate -top top

clock clk
reset reset

# Step 1: Extract properties
check_superlint -extract

# Step 2: Prove properties (required in older versions)
check_superlint -prove

# Delete old report if exists
file delete -force lint_report.txt

# Step 3: Generate report
check_superlint -report -file lint_report.txt

