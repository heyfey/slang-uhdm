`define HI 7
interface ifc;
  logic [31:0] a;
endinterface
module c(input logic [31:0] x0, x1, output logic [7:0] d0, d1);
  ifc r[2] ();
  assign r[0].a = x0;
  assign r[1].a = x1;
  assign d0 = r[0].a[`HI:0];
  assign d1 = r[1].a[`HI:0];
endmodule
module dut(input logic [31:0] x0, x1, output logic [7:0] d0, d1);
  c u(x0, x1, d0, d1);
endmodule
