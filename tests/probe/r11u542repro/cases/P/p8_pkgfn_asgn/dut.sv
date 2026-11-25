package sp;
  typedef enum logic [2:0] { A = 3'b000, B = 3'b001, C = 3'b010 } e_t;
endpackage
package kp;
  function automatic sp::e_t f(logic s);
    sp::e_t r;
    r = sp::B;
    if (s) r = sp::C;
    return r;
  endfunction
endpackage
module dut (input logic s, output sp::e_t o);
  always_comb o = kp::f(s);
endmodule
