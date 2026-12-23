typedef struct packed {
  logic [7:0] f;
  logic [7:0] g;
} e_t;
typedef struct packed {
  logic [3:0] b;
  e_t [3:0] arr;
} s_t;

module top #(parameter int K = 2) (input e_t [3:0] a, output logic [7:0] o);
  assign o = a[K-1].f[7:0];
endmodule
