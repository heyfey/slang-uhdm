package up;
  class ph;
    typedef struct { int a; int b; } s_t;
    extern function int g();
  endclass
  function int ph::g();
    s_t v;
    v.a = 1;
    return v.a;
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::ph o;
  initial begin
    o = new;
    $display(o.g(), ap::k);
  end
endmodule
