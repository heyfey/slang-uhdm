parameter int unsigned ZB = 2;
module ch(input logic a, input logic [15:0] w, output logic [4:0] y);
  if (1) begin : g
    assign y = {a, w[ZB +: 4]};
  end
endmodule
module top(input logic a, input logic [15:0] w, output logic [4:0] y [3]);
  for (genvar i = 0; i < 3; i++) begin : f
    ch c(.a(a), .w(w), .y(y[i]));
  end
endmodule
