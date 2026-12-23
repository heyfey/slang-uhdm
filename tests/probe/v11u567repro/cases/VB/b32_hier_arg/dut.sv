module leaf (input logic a); logic q; assign q = a; endmodule
module chk (input logic clk, input logic x);
  leaf u_l (.a(x));
  p_x: assert property (@(posedge clk) x) else begin
    $error("bad %b %b", u_l.q, x);
  end
endmodule
module top (input logic clk, input logic x);
  chk u_c (.clk(clk), .x(x));
endmodule
