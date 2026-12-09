module top (input logic [1:0][4:1][3:0] m, output logic [1:0][4:1][3:0] o);
  localparam W = 1;
  localparam E = 2;
  localparam F = 4;
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i][E:W] = m[i][2:1];
    assign o[i][F:3] = m[i][4:3];
  end
endmodule
