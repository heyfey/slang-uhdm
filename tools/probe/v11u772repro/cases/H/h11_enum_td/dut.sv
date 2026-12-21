package up;
  class ph;
    typedef enum { RA, RB } e_t;
    extern function int g();
  endclass
  function int ph::g();
    e_t v;
    v = RB;
    return int'(v);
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
