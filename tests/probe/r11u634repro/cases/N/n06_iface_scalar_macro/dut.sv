`define HI (2*4-1)
interface ifc;
  logic [31:0] a;
endinterface
module dut(input logic [31:0] x0, output logic [7:0] d0);
  ifc r ();
  assign r.a = x0;
  assign d0 = r.a[`HI:0];
endmodule
