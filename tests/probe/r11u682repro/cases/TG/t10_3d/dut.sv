module top(input logic [7:0] pf, output logic [7:0] o);
  typedef logic [1:0][1:0][1:0] t;
  for (genvar x = 0; x < 1; x++) begin : g
    t a [2];
  end
endmodule
