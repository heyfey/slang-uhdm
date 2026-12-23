module dut (output logic [3:0] o);
  localparam S = 2;
  typedef enum logic [3:0] { C = 2, D } e_t;
  assign o = C;
endmodule
