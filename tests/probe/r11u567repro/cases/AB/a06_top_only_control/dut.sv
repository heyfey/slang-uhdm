module top (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endmodule
