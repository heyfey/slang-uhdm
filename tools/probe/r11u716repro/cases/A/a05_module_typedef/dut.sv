module dut (output logic [1:0] y);
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
  parameter arr_t P = '{default: B};
  assign y = 2'd0;
endmodule
