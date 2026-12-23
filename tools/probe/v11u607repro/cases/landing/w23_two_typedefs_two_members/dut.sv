typedef struct packed { int unsigned w; int unsigned d; } cfg_t;
module leaf #(parameter cfg_t C = '{8, 4}) (output int o);
  typedef logic [C.w-1:0] word_t;
  typedef logic [C.d-1:0] idx_t;
  localparam int NB = $bits(word_t) + $bits(idx_t);
  assign o = NB;
endmodule
module dut (output int o);
  leaf u (.o(o));
endmodule
