module dut (output logic [3:0] o);
  localparam S = 4;
  typedef enum logic [3:0] { C = S - 1, D } e_t;
  assign o = C;
endmodule
