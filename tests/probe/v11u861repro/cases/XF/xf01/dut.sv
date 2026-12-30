module top;
  integer i, s;
  initial begin i = 0; for (; i < 3;) begin s = i; i++; end end
endmodule
