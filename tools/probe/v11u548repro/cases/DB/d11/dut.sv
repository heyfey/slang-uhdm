typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
module child #(parameter cfg_t K = '{a: 4, b: 3}) (output logic [31:0] n);
  typedef struct packed { logic [K.a-1:0] x; logic [K.b-1:0] y; } e_t;
  assign n = $bits(e_t);
endmodule
module dut (output logic [31:0] n, output logic [31:0] q);
  child u (.n(n));
  child #(.K('{a: 1, b: 2})) v (.n(q));
endmodule
