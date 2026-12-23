module top (input logic [7:0] x, output logic [7:0] o);
  logic [7:0] v;
  for (genvar j = 0; j < 2; j++) begin : g
    always_comb begin
      v[j] = x[j];
    end
  end
  assign o = v;
endmodule
