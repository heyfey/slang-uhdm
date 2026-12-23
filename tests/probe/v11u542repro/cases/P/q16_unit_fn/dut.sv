package sp;
  typedef enum logic [3:0] { A = 4'd8, B = 4'd2, C } e_t;
endpackage
function automatic logic [3:0] f(sp::e_t x);
  case (x)
    sp::A: f = sp::B;
    default: f = 4'h0;
  endcase
endfunction
module dut (input sp::e_t s, output logic [3:0] o);
  always_comb o = f(s);
endmodule
