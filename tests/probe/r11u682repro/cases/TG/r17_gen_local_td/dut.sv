module top(input logic [1:0] a, output logic [1:0] o);
  for (genvar i = 0; i < 1; i++) begin : g
    typedef logic [1:0] t;
    t w [2];
  end
  assign o = a;
endmodule
