package sp;
  typedef enum logic [3:0] { A = 4'd8, B = 4'd2, C } e_t;
endpackage
package kp;
  function automatic logic [7:0] f(sp::e_t s);
    return {sp::A, sp::B};
  endfunction
endpackage
module dut (input sp::e_t s, output logic [7:0] o);
  always_comb o = kp::f(s);
endmodule
