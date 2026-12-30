module m (input [P:0] i);
  parameter P = 3'b111;
  logic [P:0] v;
endmodule
module top;
  if (1) begin : g
    m u();
  end
endmodule
