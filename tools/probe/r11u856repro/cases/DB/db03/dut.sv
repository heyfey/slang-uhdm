module top;
  reg c;
  integer i;
  initial begin : b
    @(c) disable b;
  end
endmodule
