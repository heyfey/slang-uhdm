module dut (output logic [2:0][1:0] w);
  typedef enum logic [1:0] {A, B, C} e_t;
  localparam e_t EP = B;
  assign w = '{EP, EP, A};
endmodule
