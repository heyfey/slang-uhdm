module top(input a, output o);
  reg this;
  always @* this = a;
  assign o = this;
endmodule
