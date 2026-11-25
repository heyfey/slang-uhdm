package sp;
  typedef enum logic [3:0] { A = 4'd8, B = 4'd2, C } e_t;
endpackage
package kp;
  function automatic logic f(sp::e_t s);
    case (s)
      sp::A, sp::B: f = 1'b1;
      default: f = 1'b0;
    endcase
  endfunction
endpackage
module dut (input sp::e_t s, output logic o);
  always_comb o = kp::f(s);
endmodule
