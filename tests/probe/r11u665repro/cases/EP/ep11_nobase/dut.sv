module dut (output logic [31:0] o);
  localparam S = 2;
  typedef enum { C = S, D } e_t;
  assign o = C;
endmodule
