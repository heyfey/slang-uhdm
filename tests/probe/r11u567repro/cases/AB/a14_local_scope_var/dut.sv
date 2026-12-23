module chk (input logic clk, input logic x);
  int cnt;
  p_x: assert property (@(posedge clk) x) else begin : act
    cnt = cnt + 1;
    $error("p_x failed %0d", cnt);
  end
endmodule
module top (input logic clk, input logic x);
  chk u_c (.clk(clk), .x(x));
endmodule
