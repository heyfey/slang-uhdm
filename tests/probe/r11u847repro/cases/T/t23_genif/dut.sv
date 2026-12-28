package pk;
  typedef logic t_t;
endpackage

module top #(parameter int P = 1) (input logic d, output logic q);
  if (P == 1) begin : g
    pk::t_t v;
    assign v = d;
    assign q = v;
  end
endmodule
