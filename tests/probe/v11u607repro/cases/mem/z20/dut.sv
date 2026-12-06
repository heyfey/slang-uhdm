typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
module top #(parameter cfg_t K = '{default: 3}) (output logic [31:0] o);
  typedef logic [K.b-1:0] t;
  localparam int N = $bits(t);
  assign o = N;
endmodule
