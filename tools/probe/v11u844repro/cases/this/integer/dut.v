module top(input a, output o);
  integer this;
  always @* this = a;
  assign o = this[0];
endmodule
