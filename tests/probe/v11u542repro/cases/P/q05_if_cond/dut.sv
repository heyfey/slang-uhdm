package sp;
  typedef enum logic [3:0] { A = 4'd8, B = 4'd2, C } e_t;
endpackage
package kp;
  function automatic logic f(sp::e_t s);
    if (s == sp::A || s == sp::B) return 1'b1;
    return 1'b0;
  endfunction
endpackage
module dut (input sp::e_t s, output logic o);
  always_comb o = kp::f(s);
endmodule
