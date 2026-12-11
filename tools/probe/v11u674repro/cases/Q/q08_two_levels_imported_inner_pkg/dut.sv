package tp;
  parameter logic [15:0][3:0] TBL = {4'h2,4'h1,4'h7,4'h4,4'h8,4'hF,4'hE,4'h3,4'hD,4'hA,4'h0,4'h9,4'hB,4'h6,4'h5,4'hC};
endpackage
package tq;
  parameter logic [3:0][1:0] QT = 8'h1B;
endpackage
module top (input logic [3:0] a, output logic [3:0] y [2]);
  for (genvar r = 0; r < 2; r++) begin : g
    always_comb y[r] = tp::TBL[tq::QT[a[1:0]]];
  end
endmodule
