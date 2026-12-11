module dut (output logic [3:0] o);
  typedef enum logic [3:0] { C = 2 + 1, D } e_t;
  assign o = C;
endmodule
