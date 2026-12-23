module dut (output logic [3:0] o);
  typedef struct { logic [15:0] F; int T; } cfg_t;
  localparam cfg_t P = '{F: 16'hA5C3, T: 7};
  assign o = P.F[11:8];
endmodule
