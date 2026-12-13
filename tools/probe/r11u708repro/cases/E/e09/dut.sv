package q2;
  typedef logic [1:0] ut_e;
  typedef ut_e [0:2] row_t;
  typedef logic [5:0] flat_t;
endpackage

module child #(parameter int N = 1) (output logic [5:0] o);
  if (N > 0) begin : gi
    localparam q2::row_t UT = 6'b010101;
  end
  assign o = '0;
endmodule

module top (output logic [5:0] o1, o2);
  child #(.N(1)) u1 (.o(o1));
  child #(.N(2)) u2 (.o(o2));
endmodule
