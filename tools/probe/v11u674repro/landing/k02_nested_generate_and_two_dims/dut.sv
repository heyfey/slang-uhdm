package tp;
  parameter logic [15:0][3:0] TBL = {4'h2,4'h1,4'h7,4'h4,4'h8,4'hF,4'hE,4'h3,4'hD,4'hA,4'h0,4'h9,4'hB,4'h6,4'h5,4'hC};
  parameter logic [3:0][3:0][3:0] M = 64'h0123456789ABCDEF;
endpackage
module top (input logic [3:0] a, output logic [3:0] y [2][2], output logic [1:0] z [2]);
  for (genvar r = 0; r < 2; r++) begin : g
    for (genvar c = 0; c < 2; c++) begin : h
      always_comb begin
        y[r][c] = 0;
        for (int i = 0; i < 2; i++)
          for (int j = 0; j < 2; j++)
            y[r][c] = y[r][c] ^ tp::M[i][j];
      end
    end
    always_comb begin
      z[r] = 0;
      for (int k = 0; k < 2; k++)
        z[r] = z[r] ^ tp::TBL[k][1:0];
    end
  end
endmodule
