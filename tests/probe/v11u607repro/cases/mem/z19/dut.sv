typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
module top #(parameter cfg_t K = '{1, 2}) (output logic [31:0] o);
  typedef logic [K.b-1:0] t;
  localparam int N = $bits(t);
  assign o = N;
endmodule
