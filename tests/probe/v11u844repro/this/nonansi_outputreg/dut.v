module top(a, this);
  input a;
  output reg this;
  always @* this = a;
endmodule
