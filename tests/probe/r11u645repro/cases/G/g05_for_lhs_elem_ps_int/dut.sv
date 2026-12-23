module top (input logic [1:0][4:1][3:0] m, output logic [1:0][2:1][3:0] o);
  localparam int W = 1;
  localparam int E = 2;
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i][E:W] = m[i][2:1];
  end
endmodule
