package sp;
  typedef enum logic [3:0] { A = 9, B = 3 } e_t;
endpackage
package kp;
  function automatic logic [3:0] f(sp::e_t s);
    if (s == sp::A) return sp::B;
    return 4'h0;
  endfunction
endpackage
module dut (input sp::e_t s, output logic [3:0] o);
  always_comb o = kp::f(s);
endmodule
