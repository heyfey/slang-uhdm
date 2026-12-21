package up;
  class ph;
    typedef logic [7:0] v_t;
    extern function int g();
  endclass
  function int ph::g();
    v_t v;
    v = 8'h3;
    return v;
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
