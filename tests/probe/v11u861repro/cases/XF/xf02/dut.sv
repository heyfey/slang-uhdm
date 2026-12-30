module top;
  integer i, s;
  initial begin i = 0; for (;; i++) begin s = i; if (i > 2) break; end end
endmodule
