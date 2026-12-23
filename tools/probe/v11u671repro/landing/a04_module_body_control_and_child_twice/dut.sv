parameter int unsigned ZB = 2;
module ch(input logic a, input logic [15:0] w, output logic [4:0] y, output logic [4:0] z);
  assign z = {a, w[ZB +: 4]};
  if (1) begin : g
    assign y = {a, w[ZB +: 4]};
  end
endmodule
module top(input logic a, input logic [15:0] w, output logic [4:0] y0, output logic [4:0] y1, output logic [4:0] z0, output logic [4:0] z1);
  ch u0(.a(a), .w(w), .y(y0), .z(z0));
  ch u1(.a(a), .w(w), .y(y1), .z(z1));
endmodule
