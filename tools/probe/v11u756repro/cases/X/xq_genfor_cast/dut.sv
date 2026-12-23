module top (input logic [19:0] i, output logic [2:0] y);
  for (genvar k = 0; k < 3; k++) begin : g
    localparam W = 20;
    localparam M = W'('h0_0???);
    assign y[k] = (i ==? M);
  end
endmodule
