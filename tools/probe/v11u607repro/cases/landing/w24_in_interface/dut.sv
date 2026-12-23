typedef struct packed { int unsigned w; int unsigned d; } cfg_t;
interface bus_if #(parameter cfg_t C = '{8, 4});
  typedef logic [C.w-1:0] word_t;
  localparam int NB = $bits(word_t);
  word_t data;
endinterface
module dut (output int o);
  bus_if b ();
  assign o = b.NB;
endmodule
