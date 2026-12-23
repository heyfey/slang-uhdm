interface bus ();
  typedef struct packed { logic hi; logic lo; } pair_t;
  pair_t mem [2];
endinterface
module dut (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  localparam pair_t K = 2'b10;
  bus u ();
  assign o = K;
endmodule
