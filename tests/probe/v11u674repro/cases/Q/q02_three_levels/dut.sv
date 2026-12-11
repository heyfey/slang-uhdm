package tp;
  parameter logic [15:0][3:0] TBL = {4'h2,4'h1,4'h7,4'h4,4'h8,4'hF,4'hE,4'h3,4'hD,4'hA,4'h0,4'h9,4'hB,4'h6,4'h5,4'hC};
endpackage
module top (input logic [3:0] a, output logic [3:0] y [2]);
  for (genvar r = 0; r < 2; r++) begin : g
    logic [3:0] s [4];
    logic [1:0] t [4];
    logic [1:0] u [4];
    always_comb begin
      s[0] = a; s[1] = ~a; s[2] = a; s[3] = ~a;
      t[0] = 0; t[1] = 1; t[2] = 2; t[3] = 3;
      u[0] = 3; u[1] = 2; u[2] = 1; u[3] = 0;
      for (int k = 0; k < 2; k++)
        y[r] = tp::TBL[s[t[u[k]]]];
    end
  end
endmodule
