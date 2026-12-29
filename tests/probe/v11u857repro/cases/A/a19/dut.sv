module top(c, o);
  input c;
  output [3:0] o;
  wire signed [3:0] o = {4{c}};
endmodule
