module dut (output logic [1:0] o, output logic [1:0] o2);
  typedef struct packed { logic hi; logic lo; } pair_t;
  localparam pair_t K = 2'b10;
  pair_t mem [2];
  assign mem[0] = K;
  assign o = mem[0];
  other u (.o(o2));
endmodule
module other (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  localparam pair_t K = 2'b01;
  assign o = K;
endmodule
