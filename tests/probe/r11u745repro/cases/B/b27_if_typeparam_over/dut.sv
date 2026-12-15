module m #(parameter type T = logic [4:0]) (output logic [1:0] q);
  if (1) begin : g
    localparam T C = 3;
  end
  assign q = 2'b0;
endmodule
module top(output logic [1:0] q);
  m #(.T(logic [7:0])) u(.q(q));
endmodule
