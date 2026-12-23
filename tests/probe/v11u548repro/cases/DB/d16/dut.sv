typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
module child #(parameter cfg_t K = '{a: 4, b: 3}) (output logic [31:0] n);
  typedef struct packed { logic [K.a-1:0] x; } e_t;
  e_t s;
  assign s = '1;
  assign n = $bits(s);
endmodule
module dut (output logic [31:0] n);
  child u (.n(n));
endmodule
