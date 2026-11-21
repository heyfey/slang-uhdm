interface class Ic;
  pure virtual function int get();
endclass
class Impl implements Ic;
  virtual function int get(); return 1; endfunction
  static function int mk(int a); return a + 2; endfunction
endclass
module top(output int r);
  initial r = Impl::mk(3);
endmodule
