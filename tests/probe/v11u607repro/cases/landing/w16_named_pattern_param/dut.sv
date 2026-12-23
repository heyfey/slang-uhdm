typedef struct packed { int unsigned w; int unsigned d; } cfg_t;
module leaf #(parameter cfg_t C = '{w: 8, d: 4}) (output int o);
  typedef logic [C.w-1:0] word_t;
  localparam int NB = $bits(word_t);
  assign o = NB;
endmodule
module dut (output int o);
  leaf u (.o(o));
endmodule
