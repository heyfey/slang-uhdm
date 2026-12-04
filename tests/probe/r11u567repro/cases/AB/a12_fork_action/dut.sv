module chk (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) else fork
    $error("p_x failed");
  join
endmodule
module top (input logic clk, input logic x);
  chk u_c (.clk(clk), .x(x));
endmodule
