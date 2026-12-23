package pq;
  typedef logic [3:0] w_t;
endpackage
module m import pq::*; (input logic [3:0] a, output logic [3:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    w_t v [2];
    assign v[0] = 'h1; assign v[1] = a;
  end
  assign y = g[0].v[0] ^ g[2].v[1];
endmodule
module top(input logic [3:0] a, output logic [3:0] y);
  m u(.a(a), .y(y));
endmodule
