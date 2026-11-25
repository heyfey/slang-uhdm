package sp;
  typedef enum logic [3:0] { A = 4'd8, B = 4'd2, C } e_t;
endpackage
package kp;
  function automatic logic [3:0] h(logic [3:0] x);
    return x + 4'd1;
  endfunction
  function automatic logic [3:0] f(sp::e_t s);
    return h(sp::A) ^ h(sp::C);
  endfunction
endpackage
module dut (input sp::e_t s, output logic [3:0] o);
  always_comb o = kp::f(s);
endmodule
