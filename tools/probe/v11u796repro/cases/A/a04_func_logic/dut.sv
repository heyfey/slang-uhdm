// v11u796 grid A: a function return and argument, logic
package up;
  typedef logic [3:0] f0_t;
  typedef f0_t ff_t;
  function automatic ff_t f(ff_t a); return a; endfunction
endpackage
module top;
  import up::*;
  logic [3:0] y;
  assign y = f(4'd1);
endmodule
