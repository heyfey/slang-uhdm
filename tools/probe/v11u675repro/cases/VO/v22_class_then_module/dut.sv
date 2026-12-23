class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
class U;
  static function void run();
    R::f(1);
  endfunction
endclass
module top;
  initial R::f(2);
endmodule
