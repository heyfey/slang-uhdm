module top (input logic [1:0][4:1][3:0] m, output logic [1:0][2:1][3:0] o);
  localparam W = 1;
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i][W] = m[i][1];
    assign o[i][2] = m[i][2];
  end
endmodule
