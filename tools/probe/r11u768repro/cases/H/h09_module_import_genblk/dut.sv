package up;
  class q #(type T=int);
  endclass
  class rt;
    typedef q#(int) q_t;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    rt::q_t rq;
  endfunction
endpackage
module top;
  import up::*;
  for (genvar i = 0; i < 3; i++) begin : g
    comp c;
  end
endmodule
