module top(s, c);
  input c;
  output [1:0] s;
  reg [1:0] s = 2'b11;
  generate if (1) begin : g
    always @(posedge c) s <= s + 2'd1;
  end endgenerate
endmodule
