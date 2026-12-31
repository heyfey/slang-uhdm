typedef struct packed { logic [3:0] f; logic g; } rec_t;
module top(r, s, q);
  input  rec_t [1:0] r;
  input  rec_t s;
  output rec_t [1:0] q;
  assign q[0] = r[1];
  assign q[1] = s;
endmodule
