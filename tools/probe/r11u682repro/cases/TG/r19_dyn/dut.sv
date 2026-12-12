module top(input logic [1:0] a, output logic [1:0] o);
  typedef logic [1:0] t;
  for (genvar i = 0; i < 1; i++) begin : g
    t w [];
  end
  assign o = a;
endmodule
