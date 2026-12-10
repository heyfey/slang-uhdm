module dut (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  localparam pair_t K = 2'b10;
  wire pair_t nw [2];
  assign nw[0] = K;
  assign nw[1] = K;
  assign o = nw[0];
endmodule
