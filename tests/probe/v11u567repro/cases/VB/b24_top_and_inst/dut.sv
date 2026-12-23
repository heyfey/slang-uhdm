module chk (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endmodule
module top (input logic clk, input logic x);
  chk u_c (.clk(clk), .x(x));
endmodule
module top2 (input logic clk, input logic x);
endmodule
