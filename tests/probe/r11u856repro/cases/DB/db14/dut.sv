module top;
  reg c;
  integer i;
  initial begin : b
    wait (c) disable b;
  end
endmodule
