package p;
  typedef struct packed { logic m; logic [7:0] x; logic n; } s_t;
  parameter s_t C = '{m: 1'b0, x: 8'h5A, n: 1'b1};
endpackage
module dut (output logic [9:0] o);
  localparam p::s_t K[1] = '{p::C};
  assign o = K[0];
endmodule
