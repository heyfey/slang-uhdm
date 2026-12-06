typedef struct packed { int unsigned w; int unsigned d; } dim_t;
typedef struct packed { dim_t dims; int unsigned id; } cfg_t;
module leaf #(parameter cfg_t C = '{'{8, 4}, 1}) (output int o);
  typedef logic [C.dims.w-1:0] word_t;
  localparam int NB = $bits(word_t);
  assign o = NB;
endmodule
module dut (output int o);
  leaf u (.o(o));
endmodule
