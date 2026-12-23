`define SL(S) S``.len ()
module top(output int y);
  string s;
  initial s = "abc";
  always_comb y = `SL(s) + 1;
endmodule
