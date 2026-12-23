interface A(input logic clk);
  logic r;
endinterface
interface B(input logic c, input logic r);
  logic [3:0] q;
endinterface
module dut(input logic clk);
  A a_i(.clk(clk));
  B port(a_i.clk, a_i.r);
endmodule
