module chk (input logic clk, input logic x);
  assert property (@(posedge clk) x) else begin
    $error("failed");
  end
endmodule
module top (input logic clk, input logic x);
  chk u_c (.clk(clk), .x(x));
endmodule
