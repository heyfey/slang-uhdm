checker chk_c (logic clk, logic x);
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endchecker
module top (input logic clk, input logic x);
  chk_c u_k (clk, x);
endmodule
