module top(output logic [1:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 1'b1 + 1'b1;
    assign o[i] = {p, 1'b0};
  end
endmodule
