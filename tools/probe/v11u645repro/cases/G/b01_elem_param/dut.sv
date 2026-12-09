module top (input logic [1:0][4:1][3:0] m, output logic [1:0][2:1][3:0] o);
  localparam W = 1;
  localparam E = 2;
  localparam K = 1;
  for (genvar i = 0; i < 1; i++) begin : g
    assign o[K][E:W] = m[1][2:1];
  end
  assign o[0] = m[0][2:1];
endmodule
