package sp;
  typedef enum logic [3:0] { M0 = 0, M1 = 1, M8 = 8 } e_t;
endpackage
package kp;
  function automatic sp::e_t f(logic s);
    f = s ? sp::M1 : sp::M8;
  endfunction
endpackage
module dut (input logic s, output sp::e_t o);
  always_comb o = kp::f(s);
endmodule
