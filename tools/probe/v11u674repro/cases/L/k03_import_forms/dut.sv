package tp;
  parameter logic [15:0][3:0] TBL = {4'h2,4'h1,4'h7,4'h4,4'h8,4'hF,4'hE,4'h3,4'hD,4'hA,4'h0,4'h9,4'hB,4'h6,4'h5,4'hC};
  parameter logic [3:0][3:0][3:0] M = 64'h0123456789ABCDEF;
endpackage
package tq;
  parameter logic [3:0][3:0] QT = 16'h1234;
endpackage
module top (input logic [3:0] a, output logic [3:0] y [2], output logic [3:0] z [2], output logic [3:0] w [2]);
  import tp::*;
  import tq::QT;
  for (genvar r = 0; r < 2; r++) begin : g
    always_comb begin
      y[r] = 0; z[r] = 0; w[r] = 0;
      for (int k = 0; k < 2; k++) begin
        y[r] = y[r] ^ tp::TBL[k];
        z[r] = z[r] ^ TBL[k];
        w[r] = w[r] ^ QT[k] ^ tq::QT[k];
      end
    end
  end
endmodule
