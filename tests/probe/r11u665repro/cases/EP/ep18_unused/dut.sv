module dut (output logic [3:0] o);
  localparam S = 2;
  typedef enum logic [3:0] { C = S, D } e_t;
  e_t v;
  assign o = v;
endmodule
