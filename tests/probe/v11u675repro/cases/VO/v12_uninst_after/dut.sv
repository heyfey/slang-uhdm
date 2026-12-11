class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
module zz;
  initial R::f(1);
endmodule
module top;
  initial R::f(2);
endmodule
