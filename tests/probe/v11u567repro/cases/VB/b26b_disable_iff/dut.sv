module chk (input logic clk, input logic x, input logic y);
  assert property (@(posedge clk) disable iff (!y) x) begin
    $display("ok %b", x);
  end
endmodule
module top (input logic clk, input logic x, input logic y);
  chk u_a (.clk(clk), .x(x), .y(y));
  chk u_b (.clk(clk), .x(y), .y(x));
endmodule
