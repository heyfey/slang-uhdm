package up;
  class ph;
    typedef byte fix_t[4];
    extern function fix_t g();
  endclass
  function ph::fix_t ph::g();
    fix_t f;
    f[0] = 1;
    return f;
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
