module top (input logic [1:0][4:1][3:0] m, output logic [7:0] o);
  localparam W = 1;
  localparam E = 2;
  for (genvar i = 0; i < 1; i++) begin : g
    assign o[E:W] = m[i][1][1:0];
  end
endmodule
