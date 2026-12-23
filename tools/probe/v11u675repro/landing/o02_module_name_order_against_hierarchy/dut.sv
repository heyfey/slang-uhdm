class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
module z_leaf;
  initial R::f(1);
endmodule
module a_mid;
  z_leaf l();
  initial R::f(2);
endmodule
module m_top;
  a_mid m();
  initial R::f(3);
  initial R::f(4);
endmodule
