package sp;
  typedef enum logic [2:0] { A, B, C } e_t;
endpackage
package kp;
  function automatic logic [2:0] f(sp::e_t s);
    case (s)
      sp::A: f = 3'h5;
      sp::B: f = 3'h1;
      default: f = 3'h0;
    endcase
  endfunction
endpackage
module dut (input sp::e_t s, output logic [2:0] o);
  always_comb o = kp::f(s);
endmodule
