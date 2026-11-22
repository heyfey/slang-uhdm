module top;
  typedef struct packed { logic [3:0] p, q, r; } s3;
  typedef union tagged packed { s3 a; logic [11:0] b; } u;
  u t; logic [3:0] y;
  always_comb begin
    if (t matches tagged a '{.*, .v, .*}) y = v;
    if (t matches tagged a '{.v, .*, .w}) y = w;
    if (t matches tagged a '{.*, .*, .v}) y = v;
    if (t matches tagged a .*) y = 4'd1;
    if (t matches .*) y = 4'd2;
  end
endmodule
