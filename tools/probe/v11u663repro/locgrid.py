#!/usr/bin/env python3
# locgrid.py <outdir>: default form x override form for a generate-for bit-select of a packed parameter
import sys, os
out=sys.argv[1]
defaults={'dsz':"4'b1010",'dun':"'1",'ddec':"10",'dhex':"'hA",'dexpr':"4'd5 + 4'd5",'dcat':"{2'b10, 2'b10}"}
pkg="""package pk;
  typedef struct packed { logic [1:0] hi; logic [1:0] lo; } pr_t;
  parameter pr_t SPAT = '{hi: 2'b01, lo: 2'b10};
  parameter bit [3:0] PLIT = 4'b0110;
endpackage
"""
ovs={'none':None,'osz':"4'b0110",'ohex':"'h6",'odec':"6",'ofill':"'1",
     'opar':"PM",'oloc':"LM",'obare':"PLIT",'oqual':"pk::PLIT",'oop':"4'd3 + 4'd3",
     'ocat':"{2'b01, 2'b10}",'opat':"pk::SPAT",'opatb':"SPAT",'omem':"pk::SPAT.lo",'opos':"POS"}
for dk,dv in defaults.items():
  for ok,ov in ovs.items():
    d=os.path.join(out,f"g_{dk}_{ok}"); os.makedirs(d,exist_ok=True)
    imp = "import pk::*; " if ok in ('obare','opatb') else ""
    if ov is None: inst="sub u_s (.q(q));"
    elif ok=='opos': inst="sub #(4'b0110) u_s (.q(q));"
    else: inst=f"sub #(.WV({ov})) u_s (.q(q));"
    src=pkg+f"""module sub #(parameter bit [3:0] WV = {dv}) (output wire [3:0] q);
  for (genvar k = 0; k < 4; k++) begin : gb
    assign q[k] = WV[k];
  end
endmodule
module dut {imp}#(parameter bit [3:0] PM = 4'b0110) (output wire [3:0] q);
  localparam bit [3:0] LM = 4'b0110;
  {inst}
endmodule
"""
    open(os.path.join(d,'dut.sv'),'w').write(src)
