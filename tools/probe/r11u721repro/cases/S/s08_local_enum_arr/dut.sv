module dut (output logic [1:0] y);
  typedef enum logic [1:0] {A0, A1, A2} e_t;
  localparam e_t [1:0] PKD = '{A1, A2};
  assign y = PKD[0];
endmodule
