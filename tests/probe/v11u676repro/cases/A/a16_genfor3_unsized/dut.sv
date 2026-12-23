module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o, output logic [7:0] o2);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [7:0] v;
    always_comb begin
      v = 'h0;
      v[i] = x[i];
      v[7:4] = 4'd3;
    end
    if (i == 0) begin : z
      assign o = v;
    end
  end
  assign o2 = g[1].v;
endmodule
