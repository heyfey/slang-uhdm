module top;
  reg c;
  integer i;
  initial begin : b
    while (c) begin : inner disable b; end
  end
endmodule
