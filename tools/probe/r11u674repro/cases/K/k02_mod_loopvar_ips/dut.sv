package tp;
  parameter logic [15:0][3:0] TBL = {4'h2,4'h1,4'h7,4'h4,4'h8,4'hF,4'hE,4'h3,4'hD,4'hA,4'h0,4'h9,4'hB,4'h6,4'h5,4'hC};
endpackage
module top (input logic [7:0] a, output logic [7:0] y [2]);
  logic [7:0] s;
  always_comb begin
    s = a;
    for (int k = 0; k < 2; k++)
      s[k*4 +: 4] = tp::TBL[s[k*4 +: 4]];
    y[0] = s;
    y[1] = s;
  end
endmodule
