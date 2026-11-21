class B;
  static function int bf(int a); return a + 4; endfunction
endclass
class D extends B;
endclass
module top(output int r);
  initial r = D::bf(1);
endmodule
