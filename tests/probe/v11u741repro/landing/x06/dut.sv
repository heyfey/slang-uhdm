class B;
  int x;
endclass
typedef logic [3:0] nib_t;
typedef struct packed { logic a; logic b; } s_t;
typedef nib_t Nn;
typedef B Y;
typedef s_t Ss;
typedef B X;
typedef nib_t Na;
module top (output nib_t o, output Ss q);
  Y y;
  X x;
  Na n;
  assign o = '0;
  assign q = '0;
endmodule
