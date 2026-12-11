module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o, output logic [7:0] o2);
  logic [7:0] v;
  if (EN) begin : g
    always_comb begin
      v[7] = x[0];
    end
  end
  if (EN) begin : h
    always_comb begin
      v[6:0] = x[6:0];
      o2 = v;
    end
  end
  assign o = v;
endmodule
