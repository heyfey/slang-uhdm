typedef struct packed { int unsigned w; int unsigned d; } cfg_t;
module leaf #(parameter cfg_t C = '{8, 4}) (output int o);
  typedef logic [C.w-1:0] word_t;
  localparam int NB = $bits(word_t);
  assign o = NB;
endmodule
module dut (output int o, o2);
  localparam cfg_t WIDE = '{16, 2};
  leaf u (.o(o));
  leaf #(.C(WIDE)) u2 (.o(o2));
endmodule
