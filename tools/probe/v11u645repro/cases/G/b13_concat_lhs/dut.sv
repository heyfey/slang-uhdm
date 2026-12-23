module top (input logic [1:0][4:1][3:0] m, input logic [3:0] x, output logic [1:0][2:1][3:0] o, output logic [3:0] y);
  localparam W = 1;
  localparam E = 2;
  for (genvar i = 0; i < 1; i++) begin : g
    assign {y, o[i][E:W]} = {x, m[i][2:1]};
  end
  assign o[1] = m[1][2:1];
endmodule
