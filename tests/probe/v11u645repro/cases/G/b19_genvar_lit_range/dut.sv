module top (input logic [1:0][4:1][3:0] m, output logic [1:0][2:1][3:0] o);
  localparam W = 1;
  localparam E = 2;
  for (genvar i = 1; i >= 0; i--) begin : g
    assign o[i][E:W] = m[i][E+2:W+2];
  end
endmodule
