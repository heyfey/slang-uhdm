module ch(output logic [7:0] q);
  reg [7:0] m [4];
  always_comb begin
    foreach (m[i]) m[i] = 8'd2;
    q = m[0];
  end
endmodule
module top(output logic [7:0] o [5]);
  for (genvar i = 0; i < 3; i++) begin : l
    ch c (.q(o[i]));
  end
  ch c3 (.q(o[3]));
  ch c4 (.q(o[4]));
endmodule
