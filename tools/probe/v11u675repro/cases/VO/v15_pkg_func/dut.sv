class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
package pk;
  function automatic void g();
    R::f(1);
  endfunction
endpackage
module top;
  initial R::f(2);
endmodule
