module dut #(parameter P = 5) (output logic [3:0] o);
  typedef enum logic [3:0] { C = P, D } e_t;
  assign o = C;
endmodule
