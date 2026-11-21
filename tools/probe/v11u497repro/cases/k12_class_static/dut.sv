class C;
  static function int sf(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
endclass
module dut(input int a, output int y);
  assign y = C::sf(a);
endmodule
