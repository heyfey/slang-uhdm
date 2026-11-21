package eq;
  typedef enum logic [1:0] {AA, BB, CC} k_e;
  typedef struct packed { k_e kind; logic [5:0] num; } e_t;
endpackage
module kid #(parameter eq::e_t EC = '{kind: eq::CC, num: 6'd4}) (output int o);
  localparam eq::k_e K = EC.kind;
  localparam int N = EC.num;
  assign o = N + K;
endmodule
module top(output int o); kid u(.o(o)); endmodule
