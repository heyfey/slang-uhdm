module top;
  reg c;
  integer i;
  initial begin : b
    begin : inner disable b; end
  end
endmodule
