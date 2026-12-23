module top #(parameter int W = 2) (input logic [1:0] a, output logic [1:0] o);
  typedef logic [W-1:0] t;
  for (genvar i = 0; i < 1; i++) begin : g
    t w [2];
  end
  assign o = a;
endmodule
