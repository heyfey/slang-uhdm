module top;
  integer i, j, s;
  initial begin i = 0; j = 0; for (; i < 3; i++, j++) s = i; end
endmodule
