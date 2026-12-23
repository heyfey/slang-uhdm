parameter int unsigned ZB = 2;
module top #(parameter int K = 1) (input logic a, input logic [15:0] w, output logic [7:0] y, output logic [4:0] z [2], output logic [4:0] q);
  if (K == 1) begin : g
    always_comb begin
      y = {a, w[ZB +: 7]};
    end
  end
  for (genvar i = 0; i < 2; i++) begin : l
    if (1) begin : n
      assign z[i] = {a, w[ZB +: 4]};
    end
  end
  case (K)
    1: begin : c
      assign q = {a, w[ZB + 3:ZB]};
    end
    default: begin : d
      assign q = 5'h0;
    end
  endcase
endmodule
