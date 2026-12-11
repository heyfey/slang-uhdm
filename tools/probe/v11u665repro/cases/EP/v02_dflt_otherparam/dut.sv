module dut (output logic [3:0] o);
  localparam T = 2;
  localparam S = T;
  typedef enum logic [3:0] { C = S, D } e_t;
  assign o = C;
endmodule
