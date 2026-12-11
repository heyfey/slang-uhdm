#!/usr/bin/env python3
import sys, os
out=sys.argv[1]
pkg="""package pk;
  typedef struct packed { logic [1:0] hi; logic [1:0] lo; } pr_t;
  parameter pr_t SPAT = '{hi: 2'b01, lo: 2'b10};
  parameter pr_t SCHN = SPAT;
  parameter bit [3:0] PLIT = 4'b0110;
endpackage
"""
cells={
 'pstruct':("4'b1010","PS",""),            # parent's own struct param valued by pattern
 'pstructlit':("4'b1010","PL",""),         # parent's own struct param valued by literal
 'cast':("4'b1010","4'(pk::SPAT)",""),
 'chain':("4'b1010","pk::SCHN",""),
 'typed':("4'b1010","pk::pr_t'{hi: 2'b01, lo: 2'b10}",""),
 'posarr':("4'b1010","'{1'b0, 1'b1, 1'b1, 1'b0}",""),
 'tern':("4'b1010","1 ? 4'b0110 : 4'b0000",""),
 'patop':("4'b1010","pk::SPAT ^ 4'b0000",""),
 'dref':("W0","4'b0110","W0"),
 'drefn':("W0",None,"W0"),
 'dsys':("4'($clog2(1024))",None,""),
 'dsysov':("4'($clog2(1024))","4'b0110",""),
}
for k,(dv,ov,extra) in cells.items():
    d=os.path.join(out,f"lb_{k}"); os.makedirs(d,exist_ok=True)
    hdr = "parameter bit [3:0] W0 = 4'b1010, " if extra else ""
    inst = "sub u_s (.q(q));" if ov is None else f"sub #(.WV({ov})) u_s (.q(q));"
    src=pkg+f"""module sub #({hdr}parameter bit [3:0] WV = {dv}) (output wire [3:0] q);
  for (genvar k = 0; k < 4; k++) begin : gb
    assign q[k] = WV[k];
  end
endmodule
module dut #(parameter pk::pr_t PS = '{{hi: 2'b01, lo: 2'b10}}, parameter pk::pr_t PL = 4'b0110) (output wire [3:0] q);
  {inst}
endmodule
"""
    open(os.path.join(d,'dut.sv'),'w').write(src)
