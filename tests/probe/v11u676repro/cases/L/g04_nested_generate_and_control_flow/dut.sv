module top #(parameter bit EN = 1'b1) (input logic [7:0] x, input logic c, output logic [7:0] o [2], output logic [7:0] q [2]);
  if (EN) begin : g
    logic [7:0] ov;
    always_comb begin
      ov = x;
      ov[0] = c;
    end
    for (genvar i = 0; i < 2; i++) begin : h
      logic [7:0] v;
      logic [7:0] w;
      always_comb begin
        v = ov;
        if (c) v[7] = x[0];
        else v[6] = x[1];
        w = '0;
        case (x[1:0])
          2'd0: w[0] = c;
          default: w[1] = c;
        endcase
        for (int k = 0; k < 2; k++) w[k + 2] = x[k];
      end
      assign o[i] = v;
      assign q[i] = w;
    end
  end
endmodule
