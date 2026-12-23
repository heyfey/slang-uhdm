module chk #(parameter int W = 1) (input logic clk, input logic [W-1:0] x);
  p_x: assert property (@(posedge clk) |x) else begin : act
    $error("p_x failed %0d", W);
  end
endmodule
module top (input logic clk, input logic [3:0] x);
  chk #(.W(4)) u_w4 (.clk(clk), .x(x));
  chk #(.W(2)) u_w2 (.clk(clk), .x(x[1:0]));
endmodule
