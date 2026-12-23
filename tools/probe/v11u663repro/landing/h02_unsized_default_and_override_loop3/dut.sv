module ch #(parameter logic [7:0] P = 'hA5)(output logic [7:0] q);
  for (genvar i = 0; i < 8; i++) begin : g
    assign q[i] = P[i];
  end
endmodule
module top(output logic [7:0] o [5]);
  for (genvar k = 0; k < 3; k++) begin : l
    ch #(.P('h0F)) c (.q(o[k]));
  end
  ch #(.P('d9)) c3 (.q(o[3]));
  ch c4 (.q(o[4]));
endmodule
