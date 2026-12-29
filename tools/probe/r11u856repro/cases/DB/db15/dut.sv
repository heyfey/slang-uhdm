module top;
  reg c;
  integer i;
  initial begin : b
    if (c) begin disable b; end
  end
endmodule
