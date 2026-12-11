module dut (output logic [3:0] o);
  localparam int unsigned S = 2;
  typedef enum logic [3:0] { C = S, D } e_t;
  assign o = C;
endmodule
