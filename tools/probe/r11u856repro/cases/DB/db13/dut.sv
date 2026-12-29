module top;
  reg c;
  integer i;
  initial begin : b
    fork disable b; join
  end
endmodule
