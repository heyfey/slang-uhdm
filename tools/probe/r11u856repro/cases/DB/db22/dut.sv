module top;
  reg c;
  integer i;
  initial begin : b
    for (i = 0; i < 2; i = i + 1) begin : inner disable b; end
  end
endmodule
