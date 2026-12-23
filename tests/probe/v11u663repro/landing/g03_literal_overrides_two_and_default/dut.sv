module ch #(parameter bit [7:0] P = 8'hA5)(output logic [7:0] q);
  for (genvar i = 0; i < 8; i++) begin : g
    assign q[i] = P[i];
  end
endmodule
module top(output logic [7:0] o [3]);
  ch #(.P(8'h3C)) c0 (.q(o[0]));
  ch #(.P('h0F)) c1 (.q(o[1]));
  ch c2 (.q(o[2]));
endmodule
