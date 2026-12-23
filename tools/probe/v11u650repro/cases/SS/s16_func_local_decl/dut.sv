module dut (output logic [1:0] o);
  typedef struct packed { logic hi; logic lo; } pair_t;
  localparam pair_t K = 2'b10;
  function automatic logic [1:0] f();
    pair_t loc [2];
    loc[0] = K;
    return loc[0];
  endfunction
  assign o = f();
endmodule
