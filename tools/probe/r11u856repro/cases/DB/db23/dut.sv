module top;
  reg c;
  integer i;
  initial begin
    for (i = 0; i < 2; i = i + 1) begin : b disable b; end
  end
endmodule
