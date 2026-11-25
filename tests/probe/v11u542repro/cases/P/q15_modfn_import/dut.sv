package sp;
  typedef enum logic [3:0] { A = 4'd8, B = 4'd2, C } e_t;
endpackage
module dut (input sp::e_t s, output logic [3:0] o);
  import sp::*;
  function automatic logic [3:0] f(e_t x);
    case (x)
      A: f = sp::B;
      default: f = C;
    endcase
  endfunction
  always_comb o = f(s);
endmodule
