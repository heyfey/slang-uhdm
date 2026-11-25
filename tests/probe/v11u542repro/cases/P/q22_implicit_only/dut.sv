package sp;
  typedef enum logic [1:0] { R, G, Bl } e_t;
endpackage
package kp;
  function automatic logic [1:0] f(sp::e_t s);
    case (s)
      sp::R: f = sp::G;
      sp::Bl: f = 2'd0;
      default: f = 2'd3;
    endcase
  endfunction
endpackage
module dut (input sp::e_t s, output logic [1:0] o);
  always_comb o = kp::f(s);
endmodule
