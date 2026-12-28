typedef struct packed { logic [3:0] hi; logic [3:0] lo; } pair_t;
module sink(input pair_t p, output logic [3:0] s);
  assign s = p.hi ^ p.lo;
endmodule
module y03(input logic [7:0] d, output logic [3:0] s0, s1);
  pair_t pp;
  assign pp = '{hi: d[7:4], lo: d[3:0]};
  sink u0(.p(pp), .s(s0));
  sink u1(.p(pair_t'{hi: d[3:0], lo: d[7:4]}), .s(s1));
endmodule
