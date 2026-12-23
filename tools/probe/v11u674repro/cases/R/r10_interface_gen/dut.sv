package tp;
  parameter logic [15:0][3:0] TBL = {4'h2,4'h1,4'h7,4'h4,4'h8,4'hF,4'hE,4'h3,4'hD,4'hA,4'h0,4'h9,4'hB,4'h6,4'h5,4'hC};
endpackage
interface ifc (input logic [3:0] a);
  logic [3:0] y [2];
  for (genvar r = 0; r < 2; r++) begin : g
    always_comb begin
      y[r] = 0;
      for (int k = 0; k < 2; k++)
        y[r] = tp::TBL[k];
    end
  end
endinterface
module top (input logic [3:0] a, output logic [3:0] o);
  ifc i (a);
  assign o = i.y[0];
endmodule
