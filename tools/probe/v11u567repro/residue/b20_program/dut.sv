program prg (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endprogram
module top (input logic clk, input logic x);
  prg u_p (.clk(clk), .x(x));
endmodule
