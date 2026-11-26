typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
module dut #(parameter cfg_t K = '{a: 4, b: 3}) (output logic [31:0] n);
  logic [K.a-1:0] v;
  assign v = '1;
  assign n = $bits(v);
endmodule
