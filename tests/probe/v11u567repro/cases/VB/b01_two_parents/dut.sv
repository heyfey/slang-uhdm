module chk (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endmodule
module m1 (input logic clk, input logic x); chk u_c (.clk(clk), .x(x)); endmodule
module m2 (input logic clk, input logic x); chk u_d (.clk(clk), .x(x)); endmodule
module top (input logic clk, input logic x);
  m2 u_q (.clk(clk), .x(x));
  m1 u_p (.clk(clk), .x(x));
endmodule
