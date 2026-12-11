class R;
  extern static function void f(int a, int b);
endclass
function void R::f(int a, int b);
endfunction
module top;
  task t();
    R::f(1, 2);
  endtask
  initial t();
endmodule
