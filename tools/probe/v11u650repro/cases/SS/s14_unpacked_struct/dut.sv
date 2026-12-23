module dut (output logic [1:0] o);
  typedef struct { logic hi; logic lo; } pair_t;
  localparam pair_t K = '{hi: 1'b1, lo: 1'b0};
  pair_t mem [2];
  assign mem[0] = K;
  assign o = {mem[0].hi, mem[0].lo};
endmodule
