typedef struct packed { logic [1:0][3:0] f; } st_t;
module top (input st_t a [2], output logic [3:0] y [2]);
  always_comb for (int i = 0; i < 2; i++) y[i] = a[i].f[0];
endmodule
