module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o);
  if (EN) begin : g
    logic [7:0] v;
    always_comb begin
      v[7] = x[0];
      v[6:0] = x[7:1];
    end
    assign o = v;
  end
endmodule
