package p;
  parameter int unsigned W = 256;
  typedef struct packed { logic m; logic [W-1:0] x; logic n; } s_t;
  parameter s_t C = '{m: 1'b0, x: W'(8'h5), n: 1'b1};
endpackage
module dut (output logic [257:0] o);
  assign o = p::C;
endmodule
