parameter int unsigned ZB = 2;
module ch(input logic a, input logic [15:0] w, output logic [4:0] y);
  if (1) begin : g
    assign y = {a, w[ZB +: 4]};
  end
endmodule
module m2(input logic a, input logic [15:0] w, output logic [4:0] y);
  ch c(.a(a), .w(w), .y(y));
endmodule
module m3(input logic a, input logic [15:0] w, output logic [4:0] y);
  m2 c(.a(a), .w(w), .y(y));
endmodule
module top(input logic a, input logic [15:0] w, output logic [4:0] y);
  m3 c(.a(a), .w(w), .y(y));
endmodule
