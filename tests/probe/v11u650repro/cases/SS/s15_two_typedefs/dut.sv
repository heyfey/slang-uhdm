module dut (output logic [1:0] o, output logic [2:0] o2);
  typedef struct packed { logic hi; logic lo; } pair_t;
  typedef struct packed { logic a; logic b; logic c; } tri_t;
  localparam pair_t K = 2'b10;
  localparam tri_t T = 3'b101;
  pair_t mem [2];
  assign mem[0] = K;
  assign o = mem[0];
  assign o2 = T;
endmodule
