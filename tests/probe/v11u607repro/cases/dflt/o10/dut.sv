package pk;
  class C;
    static function int g(int p, int q = 3);
      return p + q;
    endfunction
  endclass
endpackage
module top(input int i, output int y);
  assign y = pk::C::g(i);
endmodule
