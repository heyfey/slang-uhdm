module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o);
  if (EN) begin : g
    logic [7:0] v;
    always_comb begin
      v = '0;
      v[0 +: 4] = x[3:0];
    end
    assign o = v;
  end
endmodule
