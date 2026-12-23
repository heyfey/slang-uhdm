`define AW(n) $clog2(({32'h0000_1000, 32'h0000_0100} >> (32*n)) & {32{1'b1}})
interface ifc;
  logic [31:0] a;
endinterface
module c(input logic [31:0] x0, x1, output logic [15:0] d0, d1);
  ifc r[2] ();
  assign r[0].a = x0;
  assign r[1].a = x1;
  assign d0 = 16'(r[0].a[`AW(0)-1:0]);
  assign d1 = 16'(r[1].a[`AW(1)-1:0]);
endmodule
module dut(input logic [31:0] x0, x1, output logic [15:0] d0, d1, e0, e1);
  c u0(x0, x1, d0, d1);
  c u1(x1, x0, e0, e1);
endmodule
