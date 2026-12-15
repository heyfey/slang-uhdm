module leaf #(parameter type T = logic [7:0]) (output logic [7:0] q);
  if (1) begin : g
    localparam T D = 8'd5;
    assign q = 8'(D);
  end
endmodule
module top (output logic [7:0] q0, q1);
  leaf u0 (.q(q0));
  leaf #(.T(logic [3:0])) u1 (.q(q1));
endmodule
