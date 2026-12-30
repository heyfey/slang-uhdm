// abstains: on the udp road, a parameter below the top
module top(input logic [3:0] v, output logic b);
  parameter P = 2;
  foo u1(v[P], b);
endmodule
