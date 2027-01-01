// landing 882 z03: actuals of a module no file defines: variables with initializers, reals, strings, registers
module dut (input clk, output o);
  parameter real RP = 2.5;
  parameter SP = "MODE";
  real r0 = 1.0;
  real r1 = RP;
  integer i0 = 7;
  reg [7:0] v0 = 8'h3c;
  reg [8*4:1] s0 = SP;
  wire w0 = 1'b1;
  nodef3 u0 (.a(r0), .b(r1), .c(i0), .d(v0), .e(s0), .f(w0), .g(RP), .h(SP), .clk(clk), .o(o));
  nodef3 #(.X(RP), .Y(SP)) u1 (.a(r0), .b(r1), .c(i0), .d(v0[3:0]), .e(s0), .f(w0), .g(), .h(), .clk(clk), .o());
endmodule
