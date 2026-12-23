package sp;
  typedef enum logic [3:0] { A = 4'd8, B = 4'd2, C } e_t;
endpackage
package kp;
  function automatic logic [3:0] f(sp::e_t s);
    logic [3:0] r;
    r = 4'h0;
    for (int i = 0; i < 2; i++) if (s == sp::A) r = sp::B;
    return r;
  endfunction
endpackage
module dut (input sp::e_t s, output logic [3:0] o);
  always_comb o = kp::f(s);
endmodule
