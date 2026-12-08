package p; typedef logic [2:0] w_t; endpackage
module child #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module top (input logic [2:0] a, output logic [1:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    child #(.T(p::w_t)) u (.a(a), .o(o[i]));
  end
endmodule
