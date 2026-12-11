module ch #(parameter bit [7:0] P = 8'hA5)(output logic [7:0] q);
  for (genvar i = 0; i < 8; i++) begin : g
    assign q[i] = P[i];
  end
endmodule
module top(output logic [7:0] o [5]);
  for (genvar k = 0; k < 3; k++) begin : l
    ch #(.P(8'h10 + k)) c (.q(o[k]));
  end
  if (1) begin : w
    ch c (.q(o[3]));
  end
  ch c9 (.q(o[4]));
endmodule
