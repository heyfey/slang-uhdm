package up;
  class ph;
    typedef bit edges_t[int];
    extern function int g();
  endclass
  function int ph::g();
    edges_t pr;
    pr[3] = 1;
    return pr.num();
  endfunction
endpackage
interface ifc;
  import up::*;
  int k;
endinterface
module top;
  up::ph o;
  ifc i();
  initial begin
    o = new;
    $display(o.g(), i.k);
  end
endmodule
