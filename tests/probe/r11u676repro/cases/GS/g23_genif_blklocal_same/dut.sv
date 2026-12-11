module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o);
  if (EN) begin : g
    always_comb begin
      logic [7:0] t;
      t = '0;
      t[7] = x[0];
      o = t;
    end
  end
endmodule
