module sub(o, c);
  output [7:0] o;
  input c;
  reg signed [7:0] o;
  always @(posedge c) o <= o >> 1;
endmodule
module top(input c, output [7:0] o);
  sub u(.o(o), .c(c));
endmodule
