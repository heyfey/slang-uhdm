module dut #(parameter int Depth = 8) (input logic [3:0] a, output logic [3:0] b);
  typedef struct packed { logic [$clog2(Depth):0] f; } s_t;
  s_t x;
  assign x.f = a;
  assign b = x.f;
endmodule
