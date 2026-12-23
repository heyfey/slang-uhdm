module dut (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  localparam pair_t K = 2'b10;
  pair_t mem [2][3];
  assign mem[0][0] = K;
  assign o = mem[0][0];
endmodule
