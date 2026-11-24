typedef struct packed { logic [1:0] a; logic b; } s3_t;
module sub #(parameter type T = s3_t) (input logic [2:0] d, output logic [5:0] o);
  T [1:0] r [2];
  assign r[0] = {d, d};
  assign r[1] = {~d, d};
  assign o = r[d[0]];
endmodule
module top(input logic [2:0] d, output logic [5:0] o);
  sub u(.d(d), .o(o));
endmodule
