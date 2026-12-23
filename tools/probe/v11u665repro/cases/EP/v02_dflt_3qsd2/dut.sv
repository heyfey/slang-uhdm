module dut (output logic [5:0] o);
  localparam S = 3'sd2;
  typedef enum logic [5:0] { C = S, D } e_t;
  assign o = C;
endmodule
