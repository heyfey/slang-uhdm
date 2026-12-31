extern module m #(parameter W = 2) (input [W-1:0] a, output b);
module top;
  wire [2:0] a;
  wire b;
  m #(.W(3)) u(.a(a), .b(b));
endmodule
