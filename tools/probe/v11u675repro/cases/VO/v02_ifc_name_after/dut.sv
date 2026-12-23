class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
interface zz;
  initial R::f(1);
endinterface
module top;
  zz i();
  initial R::f(2);
endmodule
