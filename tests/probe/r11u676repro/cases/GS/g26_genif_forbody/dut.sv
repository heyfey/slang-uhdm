module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o);
  if (EN) begin : g
    logic [7:0] v;
    always_comb begin
      v[0] = x[0];
      for (int i = 1; i < 8; i++)
        v = v | (x << i);
    end
    assign o = v;
  end
endmodule
