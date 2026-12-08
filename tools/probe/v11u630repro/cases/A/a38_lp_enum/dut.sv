module dut (output logic [127:0] w);
  typedef enum logic [2:0] {E0, E1, E2} e_t;
  localparam e_t A = E2;
  assign w = {A, 1'b0};
endmodule
