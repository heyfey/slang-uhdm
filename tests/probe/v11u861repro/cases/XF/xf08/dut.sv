module top;
  integer i, s;
  initial begin i = 0; for (; i < 3; i++) begin : nb s = i; end end
endmodule
