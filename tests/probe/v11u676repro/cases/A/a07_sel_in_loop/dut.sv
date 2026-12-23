module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o, output logic [7:0] o2);
  if (EN) begin : g
    logic [7:0] v;
    always_comb begin
      v = '0;
      for (int i = 0; i < 8; i++) v[i] = x[i];
    end
    assign o = v;
  end
endmodule
