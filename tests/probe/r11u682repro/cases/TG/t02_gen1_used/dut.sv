module top(input logic [15:0] pf, output logic [7:0] o);
  typedef logic [1:0][3:0] t;
  for (genvar x = 0; x < 1; x++) begin : g
    t a [2];
    assign a[0] = pf[7:0];
    assign o = a[0];
  end
endmodule
