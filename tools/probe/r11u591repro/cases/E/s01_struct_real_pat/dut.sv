module dut(output logic [63:0] o);
  typedef struct { real r; int i; } s_t;
  localparam s_t P = '{1.0, 2};
  assign o = P.i;
endmodule
