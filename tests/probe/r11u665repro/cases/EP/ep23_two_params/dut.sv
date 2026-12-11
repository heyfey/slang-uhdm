module dut #(parameter P = 3) (output logic [3:0] o);
  localparam S = 2;
  typedef enum logic [3:0] { C = S + P, D } e_t;
  assign o = C;
endmodule
