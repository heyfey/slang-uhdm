module dut (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  typedef pair_t alias_t;
  localparam alias_t K = 2'b10;
  pair_t mem [2];
  assign mem[0] = K;
  assign o = mem[0];
endmodule
