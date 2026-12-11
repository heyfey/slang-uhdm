package pk;
  typedef enum logic [1:0] {A, B, C} e_t;
  function automatic e_t fw(int unsigned f);
    return B;
  endfunction
endpackage
module top(output logic [31:0] o);
  localparam pk::e_t P = pk::fw(1);
  assign o = P;
endmodule
