module dut (output logic [3:0][1:0] w);
  typedef enum logic [1:0] {A, B, C, D} e_t;
  assign w = '{A, B, C, D};
endmodule
