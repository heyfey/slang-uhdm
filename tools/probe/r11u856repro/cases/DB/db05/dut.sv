module top;
  reg c;
  integer i;
  initial begin : b
    if (c) ; else disable b;
  end
endmodule
