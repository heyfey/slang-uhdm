module dut (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  localparam type TT = pair_t;
  localparam TT K = 2'b10;
  pair_t mem [2];
  assign mem[0] = K;
  assign o = mem[0];
endmodule
