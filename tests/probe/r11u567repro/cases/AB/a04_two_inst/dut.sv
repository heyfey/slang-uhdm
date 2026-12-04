module chk (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endmodule
module top (input logic clk, input logic x, input logic y);
  chk u_one (.clk(clk), .x(x));
  chk u_two (.clk(clk), .x(y));
endmodule
