package up;
  class ph;
    typedef bit edges_t[int];
  endclass
  class hop;
    extern function int g();
  endclass
  function int hop::g();
    int n;
    n = 0;
    begin
      ph::edges_t e;
      e[3] = 1;
      n = e.num();
    end
    return n;
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::hop o;
  initial begin
    o = new;
    $display(o.g(), ap::k);
  end
endmodule
