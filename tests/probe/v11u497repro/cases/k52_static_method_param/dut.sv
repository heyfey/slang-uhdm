package p;
  class C;
    static function int sf(int x);
      int t;
      t = 5;
      return t + x;
    endfunction
  endclass
endpackage
module dut(input int a, output int y);
  assign y = p::C::sf(a);
endmodule
