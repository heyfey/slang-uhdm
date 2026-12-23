typedef struct packed { int unsigned w; int unsigned d; } cfg_t;
module leaf #(parameter cfg_t C = '{8, 4}) (output logic [7:0] o);
  typedef logic [C.w-1:0] word_t;
  localparam logic [7:0] NB = $bits(word_t);
  assign o = NB;
endmodule
module dut (output logic [7:0] o);
  leaf u (.o(o));
endmodule
