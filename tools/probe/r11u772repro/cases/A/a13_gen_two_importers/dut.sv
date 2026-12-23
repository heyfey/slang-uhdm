package up;
  class ph;
    typedef ph edges_t[$];
    extern function int g();
  endclass
  function int ph::g();
    edges_t pr;
    pr.push_back(this);
    return pr.size();
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
package bp;
  import up::*;
  int j;
endpackage
module top;
  for (genvar i = 0; i < 2; i++) begin : gl
    up::ph o;
    initial begin
      o = new;
      $display(o.g(), ap::k, bp::j);
    end
  end
endmodule
