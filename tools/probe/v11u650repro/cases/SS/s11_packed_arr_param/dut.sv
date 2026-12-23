module dut (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  localparam pair_t [1:0] K = 4'b1001;
  pair_t mem [2];
  assign mem[0] = K[0];
  assign o = mem[0];
endmodule
