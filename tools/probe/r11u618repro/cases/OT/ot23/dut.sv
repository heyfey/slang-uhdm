package p;
  typedef struct { int unsigned A; int unsigned B; } cfg_t;
  localparam cfg_t CFG = '{A: 4, B: 8};
endpackage
module child #(parameter p::cfg_t C = p::CFG) (output logic [C.A-1:0] o);
  assign o = '0;
endmodule
module top(output logic [3:0] o);
  child #(p::CFG) u(.o(o));
endmodule
