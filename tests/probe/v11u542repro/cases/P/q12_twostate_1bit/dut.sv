package sp;
  typedef enum bit { OFF = 1'b0, ON = 1'b1 } e_t;
endpackage
package kp;
  function automatic logic f(sp::e_t s);
    if (s == sp::ON) return 1'b1;
    return 1'b0;
  endfunction
endpackage
module dut (input sp::e_t s, output logic o);
  always_comb o = kp::f(s);
endmodule
