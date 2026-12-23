module dut (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  localparam pair_t K = 2'b10;
  typedef pair_t pairs_t [2];
  pairs_t mem;
  assign mem[0] = K;
  assign o = mem[0];
endmodule
