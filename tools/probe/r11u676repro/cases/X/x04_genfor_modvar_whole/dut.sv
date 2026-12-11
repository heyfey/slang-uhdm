module top (input logic [7:0] x, output logic [7:0] o [2]);
  logic [7:0] v [2];
  for (genvar j = 0; j < 2; j++) begin : g
    always_comb begin
      v[j] = x;
      o[j] = v[j];
    end
  end
endmodule
