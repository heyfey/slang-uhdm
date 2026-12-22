// pass 784 verifier grid QV: the queried array a member of an unpacked struct variable (`$high(s.m)`)
module dut (output logic [7:0] o);
  typedef struct { logic [3:0] m [5]; } s_t;
  s_t s;
  wire [7:0] w = $high(s.m);
  assign o = w;
endmodule
