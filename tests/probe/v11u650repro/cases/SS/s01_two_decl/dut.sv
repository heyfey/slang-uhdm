module dut (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  localparam pair_t K = 2'b10;
  pair_t mem [2], aux [3];
  assign mem[0] = K;
  assign aux[0] = K;
  assign o = mem[0] ^ aux[0];
endmodule
