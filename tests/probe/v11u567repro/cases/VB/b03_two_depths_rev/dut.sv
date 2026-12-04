module chk (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endmodule
module mid (input logic clk, input logic x); chk u_deep (.clk(clk), .x(x)); endmodule
module top (input logic clk, input logic x);
  mid u_m (.clk(clk), .x(x));
  chk u_shallow (.clk(clk), .x(x));
endmodule
