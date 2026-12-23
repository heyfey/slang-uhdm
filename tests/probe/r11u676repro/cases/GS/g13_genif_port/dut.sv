module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o);
  if (EN) begin : g
    always_comb begin
      o = '0;
      o[7] = x[0];
    end
  end
endmodule
