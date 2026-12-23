typedef enum logic [1:0] { E0, E1, E2 } e_t;
module top(input logic [3:0] d, output logic [3:0] o);
  e_t [1:0] q [$];
  e_t [1:0] a [2];
  initial q.push_back({E1, E2});
  assign a[0] = d;
  assign a[1] = ~d;
  assign o = a[d[0]];
endmodule
