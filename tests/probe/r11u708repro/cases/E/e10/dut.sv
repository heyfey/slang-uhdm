package q2;
  typedef logic [1:0] ut_e;
  typedef ut_e [0:2] row_t;
  typedef logic [5:0] flat_t;
endpackage

module child (output logic [5:0] o);
  for (genvar g = 0; g < 2; g++) begin : gg
    localparam q2::row_t UT = 6'b010101;
  end
  assign o = '0;
endmodule

module top (output logic [5:0] o1, o2, o3);
  child u1 (.o(o1));
  child u2 (.o(o2));
  child u3 (.o(o3));
endmodule
