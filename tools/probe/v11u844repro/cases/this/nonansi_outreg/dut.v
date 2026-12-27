module top(a, this);
  input a;
  output this;
  reg this;
  always @* this = a;
endmodule
