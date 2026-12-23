module dut (output logic [5:0] o);
  localparam S = 2'b10;
  typedef enum logic [5:0] { C = S, D } e_t;
  assign o = C;
endmodule
