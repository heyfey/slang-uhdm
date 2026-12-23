package sp;
  typedef enum logic [3:0] { A = 4'd8, B = 4'd2, C } e_t;
endpackage
package kp;
  function automatic logic [3:0] f(logic [1:0] s);
    case (s)
      2'd0: return sp::A;
      2'd1: return sp::C;
      default: return 4'h0;
    endcase
  endfunction
endpackage
module dut (input logic [1:0] s, output logic [3:0] o);
  always_comb o = kp::f(s);
endmodule
