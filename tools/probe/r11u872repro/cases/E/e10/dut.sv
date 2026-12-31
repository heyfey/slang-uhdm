module m #(
parameter
type
 TP =
logic
 [7:0]) (input [7:0] a, output TP b);
endmodule
module top;
  wire [7:0] a;
  logic [7:0] b;
  m u(.a(a), .b(b));
endmodule
