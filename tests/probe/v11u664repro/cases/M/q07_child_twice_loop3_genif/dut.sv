module ch(output logic [3:0] q = 4'h5);
endmodule
module top(output logic [3:0] o [5]);
  for (genvar i = 0; i < 3; i++) begin : l
    ch c (.q(o[i]));
  end
  if (1) begin : g
    ch c (.q(o[3]));
  end
  ch c2 (.q(o[4]));
endmodule
