package sp;
  typedef enum logic [2:0] { A = 3'b000, B = 3'b001, C = 3'b010 } e_t;
endpackage
package kp;
  function automatic logic g(sp::e_t x);
    g = x[0];
  endfunction
  function automatic logic f(logic s);
    f = s & g(sp::B);
  endfunction
endpackage
module dut (input logic s, output logic o);
  always_comb o = kp::f(s);
endmodule
