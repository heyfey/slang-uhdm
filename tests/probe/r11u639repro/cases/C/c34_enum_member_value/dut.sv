typedef enum logic [1:0] {A, B, C} e_t;
typedef struct packed { e_t k; logic [5:0] v; } s_t;
module dut (input logic [5:0] i, output s_t o);
  always_comb o = s_t'{k: B, v: i};
endmodule
