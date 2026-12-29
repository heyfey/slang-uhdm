module top;
  reg c;
  integer i;
  initial begin : b
    do disable b; while (c);
  end
endmodule
