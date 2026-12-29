module top;
  reg c;
  integer i;
  initial begin : b
    for (i = 0; i < 2; i = i + 1) disable b;
  end
endmodule
