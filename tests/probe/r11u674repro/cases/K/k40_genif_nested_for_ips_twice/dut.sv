package tp;
  parameter logic [15:0][3:0] TBL = {4'h2,4'h1,4'h7,4'h4,4'h8,4'hF,4'hE,4'h3,4'hD,4'hA,4'h0,4'h9,4'hB,4'h6,4'h5,4'hC};
endpackage
module top #(parameter bit EN = 1) (input logic [7:0] a, output logic [7:0] y);
  if (EN) begin : g
    for (genvar j = 0; j < 1; j++) begin : h
      always_comb begin
        y = a;
        for (int k = 0; k < 2; k++)
          y[k*4 +: 4] = tp::TBL[y[k*4 +: 4]];
      end
    end
  end
endmodule
