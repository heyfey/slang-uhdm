module chk (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endmodule
module top (input logic clk, input logic [1:0] x);
  chk u_c [1:0] (.clk(clk), .x(x));
endmodule
