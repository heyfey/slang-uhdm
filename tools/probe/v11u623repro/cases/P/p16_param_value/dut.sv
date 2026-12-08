module top (input logic [3:0] b_i, output logic [3:0] o [2][2]);
  localparam logic [15:0] C = 16'h1234;
  for (genvar q = 0; q < 2; q++) begin : gq
    localparam logic [3:0] LP [2] = '{C[q*4+1 +: 4], 4'h0};
    assign o[q] = LP;
  end
endmodule
