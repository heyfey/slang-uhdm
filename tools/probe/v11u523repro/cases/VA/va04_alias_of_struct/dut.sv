typedef struct packed { logic a; logic [2:0] b; } base_t;
typedef base_t al_t;
module top(input logic [3:0] d, output logic [7:0] o);
  al_t [1:0] r [2];
  assign r[0][0] = d;
  assign r[0][1] = ~d;
  assign r[1][0].b = d[2:0];
  assign r[1][0].a = 1'b1;
  assign r[1][1] = '0;
  assign o = r[0] | r[1];
endmodule
