module chk (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endmodule
module mid (input logic clk, input logic x); chk u_c (.clk(clk), .x(x)); endmodule
module top (input logic clk, input logic x, input logic y);
  mid u_m1 (.clk(clk), .x(x));
  mid u_m0 (.clk(clk), .x(y));
endmodule
