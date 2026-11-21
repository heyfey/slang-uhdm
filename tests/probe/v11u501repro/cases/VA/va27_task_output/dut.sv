class U;
  static task automatic split(input int a, output int lo, output int hi);
    lo = a & 15; hi = a >> 4;
  endtask
endclass
module top(output int lo, output int hi);
  initial U::split(37, lo, hi);
endmodule
