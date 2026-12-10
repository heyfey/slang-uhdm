module dut (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  localparam pair_t K = 2'b10;
  pair_t d [];
  initial d = new[2];
  assign o = K;
endmodule
