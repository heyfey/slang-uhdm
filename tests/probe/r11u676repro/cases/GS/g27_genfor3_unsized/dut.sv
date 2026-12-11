module top (input logic [7:0] x, output logic [7:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [7:0] v;
    always_comb begin
      v = 'h0;
      v[i] = 1;
    end
    assign o[i] = v;
  end
endmodule
