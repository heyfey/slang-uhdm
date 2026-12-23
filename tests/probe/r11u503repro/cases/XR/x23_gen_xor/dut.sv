module top(output logic [7:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = 8'd6 ^ 8'd3;
  end
endmodule
