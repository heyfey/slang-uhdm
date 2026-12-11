class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
program zz;
  initial R::f(1);
endprogram
module top;
  zz p();
  initial R::f(2);
endmodule
