typedef struct packed { int unsigned w; int unsigned d; } cfg_t;
module leaf #(parameter cfg_t C = '{8, 4}) (output int o);
  logic [C.w-1:0] mem [C.d];
  localparam int NS = $size(mem);
  assign o = NS;
endmodule
module dut (output int o);
  leaf u (.o(o));
endmodule
