module top (input logic [1:0][1:0][4:1][3:0] m, output logic [1:0][1:0][2:1][3:0] o);
  localparam W = 1;
  localparam E = 2;
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i][0][E:W] = m[i][0][2:1];
    assign o[i][1] = m[i][1][2:1];
  end
endmodule
