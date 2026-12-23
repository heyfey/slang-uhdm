module dut(output logic [7:0] o);
  typedef enum logic [7:0] {A = 8'b11111110, B = 8'b00000001} e_t;
  assign o = A + B;
endmodule
