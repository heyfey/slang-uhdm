module dut (output logic [3:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  typedef struct packed { pair_t a; pair_t b; } quad_t;
  localparam quad_t K = 4'b1001;
  pair_t mem [2];
  assign mem[0] = K.a;
  assign o = K;
endmodule
