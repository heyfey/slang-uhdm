package q2;
  typedef logic [1:0] ut_e;
  typedef logic [0:2][1:0] row_t;
  typedef struct packed {
    row_t [0:1] U;
  } impl_t;
  localparam impl_t IMPL = '{U: 12'b010101101010};
endpackage

module top (output logic o);
  for (genvar g = 0; g < 2; g++) begin : gg
    localparam q2::row_t UT = q2::IMPL.U[g];
  end
  assign o = 1'b0;
endmodule
