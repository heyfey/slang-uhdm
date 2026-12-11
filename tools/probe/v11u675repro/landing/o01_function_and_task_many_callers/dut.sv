class R;
  extern static function void f(int a, int b);
  extern static function int h(int a);
  extern static task t(int a);
  extern function void g(int a);
endclass
function void R::f(int a, int b);
endfunction
function int R::h(int a);
  return a + 1;
endfunction
task R::t(int a);
endtask
function void R::g(int a);
endfunction
module top (input logic [3:0] a, output int y);
  R r;
  int x;
  function automatic int mf(int i);
    return R::h(i);
  endfunction
  always_comb y = R::h(1) + R::h(2);
  initial begin
    r = new;
    R::f(1, 2);
    R::t(3);
    r.g(4);
    x = mf(5);
  end
endmodule
