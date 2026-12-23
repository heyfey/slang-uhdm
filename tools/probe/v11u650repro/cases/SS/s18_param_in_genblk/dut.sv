module dut (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  pair_t mem [2];
  if (1) begin : g
    localparam pair_t K = 2'b10;
    assign mem[0] = K;
  end
  assign o = mem[0];
endmodule
