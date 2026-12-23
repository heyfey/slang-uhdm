module top (input logic [1:0][1:4][3:0] m, output logic [1:0][1:2][3:0] o);
  localparam W = 1;
  localparam E = 2;
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i][W:E] = m[i][1:2];
  end
endmodule
