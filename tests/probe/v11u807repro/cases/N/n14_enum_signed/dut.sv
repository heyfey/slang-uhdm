module dut(output logic [7:0] o);
  typedef enum logic signed [7:0] {A = 8'sb11111111, B = 8'sb00000001} e_t;
  assign o = A + B;
endmodule
