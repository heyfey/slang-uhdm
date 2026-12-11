class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
program pg;
  initial R::f(1);
endprogram
module top;
  pg p();
endmodule
