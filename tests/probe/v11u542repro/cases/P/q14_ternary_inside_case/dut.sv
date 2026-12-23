package sp;
  typedef enum logic [3:0] { A = 4'd8, B = 4'd2, C } e_t;
endpackage
package kp;
  function automatic logic [3:0] f(sp::e_t s, logic b);
    case (s)
      sp::A: f = b ? sp::B : sp::C;
      default: f = 4'h0;
    endcase
  endfunction
endpackage
module dut (input sp::e_t s, input logic b, output logic [3:0] o);
  always_comb o = kp::f(s, b);
endmodule
