package tp;
  parameter logic [15:0][3:0] TBL = {4'h2,4'h1,4'h7,4'h4,4'h8,4'hF,4'hE,4'h3,4'hD,4'hA,4'h0,4'h9,4'hB,4'h6,4'h5,4'hC};
endpackage
module top #(parameter int K = 1) (input logic [3:0] a, output logic [3:0] y);
  case (K)
    1: begin : g
      always_comb begin
        y = 0;
        for (int k = 0; k < 2; k++)
          y = tp::TBL[k];
      end
    end
    default: begin : d
      assign y = a;
    end
  endcase
endmodule
