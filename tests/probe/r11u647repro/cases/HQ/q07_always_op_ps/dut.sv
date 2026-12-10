typedef struct packed {
  logic [7:0] f;
  logic [7:0] g;
} e_t;
typedef struct packed {
  logic [3:0] b;
  e_t [3:0] arr;
} s_t;

module top (input s_t s, input logic [1:0] k, output logic [7:0] o);
  always_comb o = s.arr[k+1].f[7:0];
endmodule
