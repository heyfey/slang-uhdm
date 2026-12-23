package kp;
  typedef enum logic [2:0] { A = 3'b000, B = 3'b001, C = 3'b010 } e_t;
  function automatic logic [2:0] f(e_t s);
    case (s)
      A: f = 3'h5;
      B: f = 3'h1;
      default: f = 3'h0;
    endcase
  endfunction
endpackage
module dut (input kp::e_t s, output logic [2:0] o);
  always_comb o = kp::f(s);
endmodule
