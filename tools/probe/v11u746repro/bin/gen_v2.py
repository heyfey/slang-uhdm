#!/usr/bin/env python3
# Grid V2: the receiver of an interface port in a generate scope (where ours names
# the view's copy after the definition), against the value and form of the
# interface parameter.
import os,sys
out=sys.argv[1]
IF="""interface bus_if #(parameter int AW = {aw}, parameter int DW = 32);
{extra}  logic [AW-1:0] address;
  logic [DW-1:0] data;
  modport host (output address, output data);
  modport dev (input address, input data);
endinterface
"""
LEAF="""module leaf (input logic [3:0] i_address, output logic o);
  assign o = ^i_address;
endmodule
module dev ({port} b, output logic o);
  leaf u (.i_address(b.address[3:0]), .o(o));
endmodule
"""
def top(ifdecl, recv):
    return f"""module top (output logic [1:0] o);
{ifdecl}
  dev d0 (.b(b0), .o(o[0]));
{recv}
endmodule
"""
G1="""  if (1) begin : g
    dev d2 (.b({b}), .o(o[1]));
  end"""
cells={}
base_if="  bus_if #(.AW(8)) b0 ();\n  bus_if #(.AW(12), .DW(16)) b1 ();\n  bus_if b2 ();"
cells['w_same']=( "", IF.format(aw="8",extra="")+LEAF.format(port="bus_if.dev")+top(base_if, G1.format(b="b2")))
cells['w_ovr']=( "", IF.format(aw="8",extra="")+LEAF.format(port="bus_if.dev")+top(base_if, G1.format(b="b1")))
cells['w_ovrsame']=( "", IF.format(aw="8",extra="")+LEAF.format(port="bus_if.dev")+top(base_if, G1.format(b="b0")))
cells['w_plain']=( "", IF.format(aw="8",extra="")+LEAF.format(port="bus_if")+top(base_if, G1.format(b="b1")))
cells['w_plain_same']=( "", IF.format(aw="8",extra="")+LEAF.format(port="bus_if")+top(base_if, G1.format(b="b2")))
pk="package pk;\n  localparam int W = 8;\nendpackage\n"
cells['w_pkgdef']=("", pk+IF.format(aw="pk::W",extra="")+LEAF.format(port="bus_if.dev")+top(base_if, G1.format(b="b2")))
cells['w_pkgdef_ovr']=("", pk+IF.format(aw="pk::W",extra="")+LEAF.format(port="bus_if.dev")+top(base_if, G1.format(b="b1")))
cells['w_expr']=("", IF.format(aw="4*2",extra="")+LEAF.format(port="bus_if.dev")+top(base_if, G1.format(b="b2")))
cells['w_clog']=("", IF.format(aw="$clog2(256)",extra="")+LEAF.format(port="bus_if.dev")+top(base_if, G1.format(b="b2")))
cells['w_lp']=("", IF.format(aw="8",extra="  localparam int AW2 = AW * 2;\n  logic [AW2-1:0] wide;\n")+LEAF.format(port="bus_if.dev")+top(base_if, G1.format(b="b1")))
cells['w_lp_same']=("", IF.format(aw="8",extra="  localparam int AW2 = AW * 2;\n  logic [AW2-1:0] wide;\n")+LEAF.format(port="bus_if.dev")+top(base_if, G1.format(b="b2")))
tif="""interface bus_if #(parameter int AW = 8, parameter int DW = 32, parameter type T = logic [7:0]);
  logic [AW-1:0] address;
  logic [DW-1:0] data;
  T tv;
  modport host (output address, output data, output tv);
  modport dev (input address, input data, input tv);
endinterface
"""
cells['w_type']=("", tif+LEAF.format(port="bus_if.dev")+top(base_if, G1.format(b="b2")))
cells['w_type_ovr']=("", tif+LEAF.format(port="bus_if.dev")+top("  bus_if #(.AW(8)) b0 ();\n  bus_if #(.AW(12), .T(logic [3:0])) b1 ();\n  bus_if b2 ();", G1.format(b="b1")))
arr_if="  bus_if #(.AW(8)) b0 ();\n  bus_if #(.AW(12)) ba [2] ();"
cells['w_arr']=("", IF.format(aw="8",extra="")+LEAF.format(port="bus_if.dev")+top(arr_if, G1.format(b="ba[1]")))
loop="""  for (genvar k = 0; k < 3; k++) begin : gl
    dev d2 (.b({b}), .o());
  end"""
cells['w_loop']=("", IF.format(aw="8",extra="")+LEAF.format(port="bus_if.dev")+top(base_if, loop.format(b="b2")))
cells['w_loop_ovr']=("", IF.format(aw="8",extra="")+LEAF.format(port="bus_if.dev")+top(base_if, loop.format(b="b1")))
cc=LEAF.format(port="bus_if.dev")+"""module mid (bus_if.dev b, output logic o);
  if (1) begin : gm
    dev dd (.b(b), .o(o));
  end
endmodule
"""
cells['w_childchild']=("", IF.format(aw="8",extra="")+cc+top(base_if, "  mid m2 (.b(b2), .o(o[1]));"))
cells['w_childchild_ovr']=("", IF.format(aw="8",extra="")+cc+top(base_if, "  mid m2 (.b(b1), .o(o[1]));"))
for k,(_,s) in cells.items():
    d=os.path.join(out,k); os.makedirs(d,exist_ok=True); open(os.path.join(d,'dut.sv'),'w').write(s)
