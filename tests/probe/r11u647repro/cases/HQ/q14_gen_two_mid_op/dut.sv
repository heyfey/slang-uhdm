typedef struct packed {
  logic [7:0] f;
  logic [7:0] g;
} e_t;
typedef struct packed {
  logic [3:0] b;
  e_t [3:0] arr;
} s_t;

typedef struct packed {
  logic [3:0] c;
  s_t [1:0] ss;
} t_t;
module top (input t_t t, output logic [7:0] o [2]);
  for (genvar d = 1; d <= 2; d++) begin : g
    assign o[d-1] = t.ss[d-1].arr[d+1].f[7:0];
  end
endmodule
