module top(input a, output o);
  wire [1:0] this;
  assign this = {a, a};
  assign o = this[0];
endmodule
