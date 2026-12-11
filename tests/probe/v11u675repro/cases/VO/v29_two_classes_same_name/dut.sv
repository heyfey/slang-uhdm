class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
class S;
  extern static function void f(int a);
endclass
function void S::f(int a);
endfunction
module top;
  initial R::f(1);
  initial S::f(2);
endmodule
