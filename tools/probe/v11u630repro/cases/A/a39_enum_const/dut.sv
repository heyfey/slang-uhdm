module dut (output logic [127:0] w);
  typedef enum logic [2:0] {E0, E1, E2} e_t;
  parameter [1:0] A = 1;
  assign w = {A, E2};
endmodule
