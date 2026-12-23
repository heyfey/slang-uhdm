class U;
  static function automatic int fact(int n);
    if (n <= 1) return 1;
    return n * U::fact(n - 1);
  endfunction
endclass
module top(output int r);
  initial r = U::fact(4);
endmodule
