module dut (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  localparam pair_t K [2] = '{2'b10, 2'b01};
  pair_t mem [2];
  assign mem[0] = K[0];
  assign o = mem[0];
endmodule
