package sp;
  typedef enum logic [7:0] { A = 8'h1f, B = 8'h20 } e_t;
endpackage
package kp;
  function automatic logic f(sp::e_t s);
    case (s)
      sp::A: f = 1'b1;
      default: f = 1'b0;
    endcase
  endfunction
endpackage
module dut (input sp::e_t s, output logic o);
  always_comb o = kp::f(s);
endmodule
