module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o);
  logic [7:0] v;
  if (EN) begin : g
    always_comb begin
      v = '0;
      v[7] = x[0];
    end
  end
  assign o = v;
endmodule
