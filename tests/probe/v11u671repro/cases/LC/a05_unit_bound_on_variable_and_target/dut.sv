parameter int unsigned ZB = 2;
module top(input logic a, input logic [15:0] w, output logic [15:0] y, output logic [4:0] z);
  logic [15:0] v;
  always_comb v = w;
  if (1) begin : g
    assign y[ZB +: 4] = w[3:0];
    assign z = {a, v[ZB +: 4]};
  end
  assign y[1:0] = 2'b0;
  assign y[15:6] = 10'h0;
endmodule
