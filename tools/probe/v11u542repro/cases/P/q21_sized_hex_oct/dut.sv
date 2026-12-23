package sp;
  typedef enum logic [5:0] { A = 6'o17, B = 6'h2a, C = 6'd9 } e_t;
endpackage
package kp;
  function automatic logic [5:0] f(sp::e_t s);
    case (s)
      sp::A: f = 6'd1;
      sp::B: f = 6'd2;
      sp::C: f = 6'd3;
      default: f = 6'd0;
    endcase
  endfunction
endpackage
module dut (input sp::e_t s, output logic [5:0] o);
  always_comb o = kp::f(s);
endmodule
