module top(output logic [1:0] o);
  typedef enum logic [1:0] {E0, E1, E2, E3} e_t;
  localparam e_t X = E1;
  assign o = X ^ E2;
endmodule
