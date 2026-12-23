module top(output logic [7:0] wa);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [7:0] x;
    assign x = $bits('h1);
  end
  assign wa = g[0].x;
endmodule
