package up;
  parameter int SB = 64;
  typedef logic signed [SB-1:0] bs_t;
  class c;
    int m;
    extern function int f(bs_t v);
  endclass
  function int c::f(bs_t v);
    return m + int'(v);
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::c o;
  initial begin
    o = new;
    $display(o.f(5), ap::k);
  end
endmodule
