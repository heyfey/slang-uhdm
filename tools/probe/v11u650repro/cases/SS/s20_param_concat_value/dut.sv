module dut (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  localparam pair_t K = {1'b1, 1'b0};
  pair_t mem [2];
  assign mem[0] = K;
  assign o = mem[0];
endmodule
