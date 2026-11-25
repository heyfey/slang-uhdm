package sp;
  parameter int W = 5;
  typedef enum logic [3:0] { A = W, B = W + 1, C } e_t;
endpackage
package kp;
  function automatic logic [3:0] f(sp::e_t s);
    case (s)
      sp::A: f = 4'h5;
      sp::B: f = 4'h6;
      default: f = sp::C;
    endcase
  endfunction
endpackage
module dut (input sp::e_t s, output logic [3:0] o);
  always_comb o = kp::f(s);
endmodule
