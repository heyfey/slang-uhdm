typedef logic [5:0] six_t;
module leaf(input logic a, output logic y);
  assign y = ~a;
endmodule
module top(input logic [5:0] a, output logic [5:0] y, output logic [15:0] z);
  leaf u [$bits(six_t)-1:0] (.a(a), .y(y));
  leaf v [$bits(shortint)] (.a(16'h00ff), .y(z));
endmodule
