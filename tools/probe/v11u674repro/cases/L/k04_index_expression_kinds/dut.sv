package tp;
  parameter logic [15:0][3:0] TBL = {4'h2,4'h1,4'h7,4'h4,4'h8,4'hF,4'hE,4'h3,4'hD,4'hA,4'h0,4'h9,4'hB,4'h6,4'h5,4'hC};
  parameter logic [3:0][3:0][3:0] M = 64'h0123456789ABCDEF;
endpackage
module top (input logic [3:0] a, output logic [3:0] y [2], output logic [3:0] z [2]);
  for (genvar r = 0; r < 2; r++) begin : g
    logic [3:0] s [2];
    always_comb begin
      s[0] = a; s[1] = ~a;
      y[r] = 0;
      for (int k = 0; k < 2; k++) begin
        y[r] = y[r] ^ tp::TBL[k + 1];
        y[r] = y[r] ^ tp::TBL[s[r] + k];
        y[r] = y[r] ^ tp::TBL[{k[0], 1'b0}];
      end
      z[r] = tp::TBL[r] ^ tp::TBL[a];
    end
  end
endmodule
