module dut (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  localparam pair_t K = 2'b10;
  logic [1:0] r;
  always_comb begin
    pair_t loc [2];
    loc[0] = K;
    r = loc[0];
  end
  assign o = r;
endmodule
