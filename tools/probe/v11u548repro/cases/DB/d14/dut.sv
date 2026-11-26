typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
module child #(parameter cfg_t K = '{a: 4, b: 3}) (output logic [31:0] n);
  typedef logic [K.a-1:0] a_t;
  assign n = $bits(a_t);
endmodule
module dut (output logic [31:0] n, output logic [31:0] q);
  child u (.n(n));
  child #(.K('{a: 1, b: 2})) v (.n(q));
endmodule
