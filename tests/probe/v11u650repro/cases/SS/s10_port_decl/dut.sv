typedef logic unused_t;
module dut (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  localparam pair_t K = 2'b10;
  pair_t mem [2];
  sub u (.mi(mem), .o(o));
  assign mem[0] = K;
  assign mem[1] = K;
endmodule
module sub (input logic [1:0] mi [2], output logic [1:0] o);
  assign o = mi[0];
endmodule
