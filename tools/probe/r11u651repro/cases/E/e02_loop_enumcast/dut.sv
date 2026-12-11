package pk;
  typedef enum logic [1:0] {A, B, C} e_t;
  function automatic int unsigned fw(e_t f);
    case (f)
      A: return 8; B: return 16; C: return 32;
      default: return 0;
    endcase
  endfunction
  function automatic int unsigned sum();
    automatic int unsigned s = 0;
    for (int unsigned i = 0; i < 3; i++)
      s += fw(e_t'(i));
    return s;
  endfunction
endpackage
module top(output logic [31:0] o);
  localparam int unsigned P = pk::sum();
  assign o = P;
endmodule
