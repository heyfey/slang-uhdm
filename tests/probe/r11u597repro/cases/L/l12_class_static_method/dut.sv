class C;
  static function int f(int x);
    int r;
    r = x;
    while (r > 0) begin
      int t;
      t = r - 1;
      r = t;
    end
    return r;
  endfunction
endclass
module dut(input int a, output int y);
  initial y = C::f(a);
endmodule
