class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
interface ifc;
  initial R::f(1);
endinterface
module top;
  ifc i();
endmodule
