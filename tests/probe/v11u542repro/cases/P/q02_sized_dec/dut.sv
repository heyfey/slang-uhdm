package sp;
  typedef enum logic [3:0] { A = 4'd8, B = 4'd2, C } e_t;
endpackage
package kp;
  function automatic logic [3:0] f(sp::e_t s);
    case (s)
      sp::A: f = 4'h5;
      sp::C: f = 4'h1;
      default: f = sp::B;
    endcase
  endfunction
endpackage
module dut (input sp::e_t s, output logic [3:0] o);
  always_comb o = kp::f(s);
endmodule
