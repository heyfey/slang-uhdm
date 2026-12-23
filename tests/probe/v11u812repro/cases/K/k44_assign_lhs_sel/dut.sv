module top(output logic [2:0][1:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam p = 1'b1 + 1'b1;
    assign o[i] = p;
  end
endmodule
