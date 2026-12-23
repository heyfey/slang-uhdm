module dut (output logic [5:0] o);
  localparam S = 2_0;
  typedef enum logic [5:0] { C = S, D } e_t;
  assign o = C;
endmodule
