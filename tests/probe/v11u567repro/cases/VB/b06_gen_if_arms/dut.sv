module chk (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endmodule
module mid #(parameter int P = 0) (input logic clk, input logic x);
  if (P) begin : ga
    chk u_a (.clk(clk), .x(x));
  end else begin : gb
    chk u_b (.clk(clk), .x(x));
  end
endmodule
module top (input logic clk, input logic x);
  mid #(.P(0)) u_0 (.clk(clk), .x(x));
  mid #(.P(1)) u_1 (.clk(clk), .x(x));
endmodule
