`define QS(Q) Q``.size()
module top(output int y);
  int qq[$];
  initial qq.push_back(1);
  always_comb y = `QS(qq) + 1;
endmodule
