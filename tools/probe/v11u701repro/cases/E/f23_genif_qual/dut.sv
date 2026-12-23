package pq;
  typedef logic [3:0] w_t;
endpackage
module m (input logic [3:0] a, output logic [3:0] y);
  if (1) begin : g
    pq::w_t v [2];
    assign v[0] = a; assign v[1] = ~a;
  end
  assign y = g.v[0] ^ g.v[1];
endmodule
module top(input logic [3:0] a, output logic [3:0] y);
  m u(.a(a), .y(y));
endmodule
