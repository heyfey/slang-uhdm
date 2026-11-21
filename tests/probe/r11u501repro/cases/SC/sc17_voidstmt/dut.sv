class C;
  static int n;
  static function void vf(int a); n = a; endfunction
endclass
module top;
  initial C::vf(1);
endmodule
