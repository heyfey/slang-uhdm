#!/usr/bin/env python3
# chaingrid.py <outdir>: chains of instances passing a pattern-valued struct parameter down through bit parameters
import sys, os
out=sys.argv[1]
PKG="""package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t SV = '{a: 4'h3, b: 4'hC};
  parameter s_t SP = '{4'h3, 4'hC};
  parameter s_t SR = '{a: {2{2'b01}}, b: 4'hC};
endpackage
"""
LEAF="""module lf #(parameter bit [7:0] LV = '0)(output logic [7:0] q);
  assign q = LV;
endmodule
"""
LEAFG="""module lf #(parameter bit [7:0] LV = '0)(output logic [7:0] q);
  for (genvar k = 0; k < 8; k++) begin : gk
    assign q[k] = LV[k];
  end
endmodule
"""
def mid(name, form, child, inst):
    return f"""module {name} #(parameter {form} XV = 8'h5A)(output logic [7:0] q);
  {inst.format(child=child)}
endmodule
"""
cells={}
# two levels
cells['c01_two']=PKG+LEAF+mid('md','bit [7:0]','lf',"{child} #(.LV(XV)) i (.q(q));")+"""module dut(output logic [7:0] o);
  md #(.XV(pk::SV)) m (.q(o));
endmodule
"""
# three levels (md2 -> md -> lf)
md2="""module mt #(parameter bit [7:0] TV = 8'h01)(output logic [7:0] q);
  md #(.XV(TV)) n (.q(q));
endmodule
"""
cells['c02_three']=PKG+LEAF+mid('md','bit [7:0]','lf',"{child} #(.LV(XV)) i (.q(q));")+md2+"""module dut(output logic [7:0] o);
  mt #(.TV(pk::SV)) t (.q(o));
endmodule
"""
cells['c03_three_twice_bare']=PKG+LEAF+mid('md','bit [7:0]','lf',"{child} #(.LV(XV)) i (.q(q));")+md2+"""module dut import pk::*; (output logic [7:0] o, output logic [7:0] p);
  mt #(.TV(SV)) t0 (.q(o));
  mt #(.TV(SV)) t1 (.q(p));
endmodule
"""
cells['c04_gen3']=PKG+LEAF+mid('md','bit [7:0]','lf',"{child} #(.LV(XV)) i (.q(q));")+"""module dut(output logic [7:0] o);
  for (genvar j = 0; j < 3; j++) begin : gg
    md #(.XV(pk::SV)) m (.q());
  end
  assign o = '0;
endmodule
"""
cells['c05_inner_in_gen3']=PKG+LEAF+mid('md','bit [7:0]','lf',"for (genvar j = 0; j < 3; j++) begin : gi\n    {child} #(.LV(XV)) i (.q());\n  end\n  assign q = '0;")+"""module dut(output logic [7:0] o);
  md #(.XV(pk::SV)) m (.q(o));
endmodule
"""
cells['c06_positional']=PKG+LEAF+mid('md','bit [7:0]','lf',"{child} #(XV) i (.q(q));")+"""module dut(output logic [7:0] o);
  md #(pk::SV) m (.q(o));
endmodule
"""
cells['c07_leaf_bitread']=PKG+LEAFG+mid('md','bit [7:0]','lf',"{child} #(.LV(XV)) i (.q(q));")+"""module dut(output logic [7:0] o);
  md #(.XV(pk::SV)) m (.q(o));
endmodule
"""
cells['c08_mid_logic']=PKG+LEAF+mid('md','logic [7:0]','lf',"{child} #(.LV(XV)) i (.q(q));")+"""module dut(output logic [7:0] o);
  md #(.XV(pk::SV)) m (.q(o));
endmodule
"""
cells['c09_mid_asc']=PKG+LEAF+mid('md','bit [0:7]','lf',"{child} #(.LV(XV)) i (.q(q));")+"""module dut(output logic [7:0] o);
  md #(.XV(pk::SV)) m (.q(o));
endmodule
"""
cells['c10_positional_pat']=PKG+LEAF+mid('md','bit [7:0]','lf',"{child} #(.LV(XV)) i (.q(q));")+"""module dut(output logic [7:0] o);
  md #(.XV(pk::SP)) m (.q(o));
endmodule
"""
cells['c11_repl_member']=PKG+LEAF+mid('md','bit [7:0]','lf',"{child} #(.LV(XV)) i (.q(q));")+"""module dut(output logic [7:0] o);
  md #(.XV(pk::SR)) m (.q(o));
endmodule
"""
cells['c12_mid_localparam']=PKG+LEAF+mid('md','bit [7:0]','lf',"localparam bit [7:0] YV = XV;\n  {child} #(.LV(YV)) i (.q(q));")+"""module dut(output logic [7:0] o);
  md #(.XV(pk::SV)) m (.q(o));
endmodule
"""
cells['c13_mid_literal_ov']=PKG+LEAF+mid('md','bit [7:0]','lf',"{child} #(.LV(XV)) i (.q(q));")+"""module dut(output logic [7:0] o);
  md #(.XV(8'h3C)) m (.q(o));
endmodule
"""
cells['c14_leaf_asc']=PKG+LEAF.replace("bit [7:0] LV","bit [0:7] LV")+mid('md','bit [7:0]','lf',"{child} #(.LV(XV)) i (.q(q));")+"""module dut(output logic [7:0] o);
  md #(.XV(pk::SV)) m (.q(o));
endmodule
"""
for k,v in cells.items():
    d=os.path.join(out,k); os.makedirs(d,exist_ok=True); open(os.path.join(d,'dut.sv'),'w').write(v)
