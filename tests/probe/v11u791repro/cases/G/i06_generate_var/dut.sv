// v11u791 grid G: i06_generate_var
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    bs_t m_bits;
  endclass
endpackage
package t;
  import up::*;
  function automatic void f(P h);
  endfunction
endpackage
module top;
  import up::*;
  import t::*;
  for (genvar gi = 0; gi < 3; gi++) begin : g
    P gh;
  end
endmodule
