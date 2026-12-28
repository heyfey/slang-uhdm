module top (input logic clk, a, b, c);
  always @(posedge clk) begin
    assert property (c |-> first_match(a ##1 b));
  end
endmodule
