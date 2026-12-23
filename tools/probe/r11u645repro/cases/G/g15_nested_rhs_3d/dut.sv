module top (input logic [1:0][1:0][4:1][3:0] m, output logic [1:0][1:0][2:1][3:0] o);
  localparam W = 1;
  localparam E = 2;
  for (genvar i = 0; i < 2; i++) begin : g
    for (genvar j = 0; j < 2; j++) begin : h
      assign o[i][j][2:1] = m[i][j][E:W];
    end
  end
endmodule
