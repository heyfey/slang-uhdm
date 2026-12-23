module dut (output logic [1:0] o);
  typedef union packed { logic [1:0] a; struct packed { logic hi; logic lo; } b; } pair_t;
  localparam pair_t K = 2'b10;
  pair_t mem [2];
  assign mem[0] = K;
  assign o = mem[0];
endmodule
