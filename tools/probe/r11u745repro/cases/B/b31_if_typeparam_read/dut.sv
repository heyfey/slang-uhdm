module m #(parameter type T = logic [4:0]) (output logic [4:0] q);
  if (1) begin : g
    localparam T C = 3;
    assign q = C;
  end
endmodule
module top(output logic [4:0] q);
  m u(.q(q));
endmodule
