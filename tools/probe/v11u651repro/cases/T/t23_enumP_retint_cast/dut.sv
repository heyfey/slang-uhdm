module top(output logic [31:0] o);
  typedef enum int {A, B, C} e_t;
  function automatic e_t fw(e_t f);
    return e_t'(f);
  endfunction
  localparam e_t P = fw(e_t'(1));
  assign o = P;
endmodule
