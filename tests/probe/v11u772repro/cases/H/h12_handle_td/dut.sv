package up;
  class ph;
    typedef ph h_t;
    extern function int g();
  endclass
  function int ph::g();
    h_t v;
    v = this;
    return v == null;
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
