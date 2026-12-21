package up;
  class ph;
    typedef byte fix_t[4];
    extern function int g();
  endclass
  function int ph::g();
    fix_t f = '{1, 2, 3, 4};
    return f[2];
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
