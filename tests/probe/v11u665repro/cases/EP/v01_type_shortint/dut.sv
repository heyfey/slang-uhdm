module dut (output logic [3:0] o);
  localparam shortint S = 2;
  typedef enum logic [3:0] { C = S, D } e_t;
  assign o = C;
endmodule
