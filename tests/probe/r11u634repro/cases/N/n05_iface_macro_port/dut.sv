`define HI (2*4-1)
interface ifc;
  logic [31:0] a;
endinterface
module sub(input logic [7:0] i, output logic [7:0] o);
  assign o = i;
endmodule
module dut(input logic [31:0] x0, output logic [7:0] d0);
  ifc r[2] ();
  assign r[0].a = x0;
  assign r[1].a = x0;
  sub u(.i(r[1].a[`HI:0]), .o(d0));
endmodule
