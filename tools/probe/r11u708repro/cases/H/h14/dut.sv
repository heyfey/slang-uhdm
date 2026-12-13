package q2;
  typedef logic [1:0] ut_e;
  typedef ut_e [0:2] row_t;
  typedef struct packed {
    logic [3:0]  pad;
    row_t [0:1]  UnitTypes;
  } impl_t;
  localparam impl_t IMPL = '{pad: 4'h9, UnitTypes: {2'b01, 2'b01, 2'b01, 2'b10, 2'b10, 2'b10}};
endpackage

module child (output logic [5:0] o);
  for (genvar g = 0; g < 2; g++) begin : gg
    localparam q2::row_t UT = q2::IMPL.UnitTypes[g];
  end
  assign o = '0;
endmodule

module top (output logic [5:0] o1, o2, o3);
  child u1 (.o(o1));
  child u2 (.o(o2));
  child u3 (.o(o3));
endmodule
