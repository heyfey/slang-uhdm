module dut (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  localparam pair_t K = 2'b10;
  localparam pair_t K2 = K;
  pair_t mem [2];
  assign mem[0] = K2;
  assign o = mem[0];
endmodule
