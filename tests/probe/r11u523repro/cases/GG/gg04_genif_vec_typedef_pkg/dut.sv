package p;
  typedef logic [3:0] n_t;
endpackage
module top #(parameter int W = 2) (input logic [3:0] v, output logic [7:0] o);
  if (W > 1) begin : g
    p::n_t [1:0] a;
    assign a = {v, ~v};
    assign o = a;
  end
endmodule
