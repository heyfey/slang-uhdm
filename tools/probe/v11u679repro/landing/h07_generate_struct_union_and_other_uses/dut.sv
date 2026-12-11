module top #(parameter N = 2)(input logic [7:0] i, output logic [7:0] o, output int w);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  typedef s_t [1:0] sa_t;
  typedef sa_t sb_t;
  typedef union packed { logic [3:0] r; s_t s; } u_t;
  typedef u_t [1:0] ua_t;
  typedef logic [1:0] n_t;
  typedef n_t [N-1:0] na_t;
  typedef na_t [N-1:0] nb_t;
  sa_t x;
  sb_t y;
  ua_t z;
  nb_t k;
  for (genvar g = 0; g < 2; g++) begin : gl
    typedef n_t [1:0] gt_t;
    gt_t gv;
    na_t gw;
    assign gv = i[3:0];
    assign gw = gv;
  end
  if (N == 2) begin : gi
    nb_t gq;
    assign gq = i;
  end
  always_comb begin
    x = i; y = x; z = y; k = nb_t'(z);
  end
  assign o = k ^ 8'(gl[1].gw);
  assign w = $bits(nb_t) + $bits(sa_t);
endmodule
