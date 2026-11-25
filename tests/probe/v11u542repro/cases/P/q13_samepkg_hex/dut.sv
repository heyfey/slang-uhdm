package kp;
  typedef enum logic [7:0] { A = 8'h1f, B = 'h20 } e_t;
  function automatic logic [7:0] f(e_t s);
    case (s)
      kp::A: f = kp::B;
      default: f = kp::A;
    endcase
  endfunction
endpackage
module dut (input kp::e_t s, output logic [7:0] o);
  always_comb o = kp::f(s);
endmodule
