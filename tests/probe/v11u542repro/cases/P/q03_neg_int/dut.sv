package sp;
  typedef enum int { A = -1, B = 2, C } e_t;
endpackage
package kp;
  function automatic int f(sp::e_t s);
    if (s == sp::A) return 1;
    if (s == sp::C) return sp::B;
    return 0;
  endfunction
endpackage
module dut (input sp::e_t s, output int o);
  always_comb o = kp::f(s);
endmodule
