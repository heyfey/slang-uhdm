class C;
  static function int f(); return 7; endfunction
endclass
module top(output int r);
  initial r = C::f();
endmodule
