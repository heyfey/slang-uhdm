class U;
  int v;
  static function U mk(int a); U u = new; u.v = a; return u; endfunction
  function int get(); return v; endfunction
endclass
module top(output int r);
  initial r = U::mk(4).get();
endmodule
