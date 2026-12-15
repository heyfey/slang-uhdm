module m #(parameter type T = logic [4:0]) (output logic [1:0] q);
  for (genvar k = 0; k < 2; k++) begin : g
    localparam T C = 5'd3;
  end
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q);
  m u(.q(q));
endmodule
