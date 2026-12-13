package q2;
  typedef logic [1:0] ut_e;
  typedef ut_e [0:2] row_t;
  typedef logic [5:0] flat_t;
endpackage

module top (output logic [5:0] o);
  for (genvar g = 0; g < 3; g++) begin : gg
    localparam q2::row_t UT = 6'b010101;
  end
  for (genvar g = 0; g < 2; g++) begin : hh
    localparam q2::row_t UT = 6'b000111;
  end
endmodule
