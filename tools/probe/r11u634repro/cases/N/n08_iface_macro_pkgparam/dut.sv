package p;
  localparam int HW = 4;
endpackage
`define HI (p::HW*2-1)
interface ifc;
  logic [31:0] a;
endinterface
module dut(input logic [31:0] x0, output logic [7:0] d0);
  ifc r[2] ();
  assign r[0].a = x0;
  assign r[1].a = x0;
  assign d0 = r[0].a[`HI:0];
endmodule
