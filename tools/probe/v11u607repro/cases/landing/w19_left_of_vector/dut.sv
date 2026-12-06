typedef struct packed { int unsigned w; int unsigned d; } cfg_t;
module leaf #(parameter cfg_t C = '{8, 4}) (output int o);
  logic [C.w-1:0] v;
  localparam int NL = $left(v);
  assign o = NL;
endmodule
module dut (output int o);
  leaf u (.o(o));
endmodule
