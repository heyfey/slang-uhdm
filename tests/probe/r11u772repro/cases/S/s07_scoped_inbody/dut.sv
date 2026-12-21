package up;
  class ph;
    typedef bit edges_t[int];
  endclass
  class hop;
    function int g();
      ph::edges_t e;
      e[3] = 1;
      return e.num();
    endfunction
  endclass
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
