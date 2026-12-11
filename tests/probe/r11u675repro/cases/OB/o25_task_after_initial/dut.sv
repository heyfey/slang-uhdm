class R;
  extern static function void f(int a);
endclass
function void R::f(int a);
endfunction
module top;
  initial R::f(1);
  task t();
    R::f(2);
  endtask
endmodule
