package pk;
  typedef enum logic [1:0] {A, B, C} e_t;
  function automatic int unsigned fw(e_t f);
    case (f)
      A: return 8; B: return 16; C: return 32;
      default: return 0;
    endcase
  endfunction
endpackage
module top(output logic [31:0] o);
  localparam int unsigned P = pk::fw(pk::B) + pk::fw(pk::C);
  assign o = P;
endmodule
