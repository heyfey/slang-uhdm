typedef struct packed { logic [1:0][3:0] f; } st_t;
module top (input st_t a [2], output logic [3:0] y [2]);
  for (genvar i = 0; i < 2; ++i) begin : g
    always_comb y[i] = a[i].f[0];
  end
endmodule
