module top(input a, output reg o);
  always @* begin : b
    reg this;
    this = a;
    o = this;
  end
endmodule
