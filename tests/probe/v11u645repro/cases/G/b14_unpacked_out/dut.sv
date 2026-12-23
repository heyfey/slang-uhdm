module top (input logic [4:1][3:0] m [2], output logic [2:1][3:0] o [2]);
  localparam W = 1;
  localparam E = 2;
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i][E:W] = m[i][2:1];
  end
endmodule
