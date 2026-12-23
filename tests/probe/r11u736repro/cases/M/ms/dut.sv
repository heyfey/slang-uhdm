package q2;
  typedef enum logic [2:0] { A = 3'h0, B = 3'h1 } pad_type_e;
  parameter int N = 1;
  typedef struct packed { pad_type_e [N-1:0] dio; logic [1:0] sel; } cfg_t;
  parameter cfg_t D = '{ dio: {N{A}}, sel: 2'd1 };
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule
