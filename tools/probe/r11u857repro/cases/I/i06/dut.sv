module top(s, c);
  input c;
  output [1:0] s;
  wire [1:0] s = {c, c};
endmodule
