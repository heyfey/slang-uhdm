package pq;
  typedef logic [3:0] w_t;
endpackage
module m import pq::*; #(parameter int K = 1) (input logic [3:0] a, output logic [3:0] y);
  w_t v [2];
  assign v[0] = a; assign v[1] = a ^ K;
  assign y = v[0] ^ v[1];
endmodule
module top(input logic [3:0] a, output logic [3:0] y [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    m #(.K(i)) u(.a(a), .y(y[i]));
  end
endmodule
