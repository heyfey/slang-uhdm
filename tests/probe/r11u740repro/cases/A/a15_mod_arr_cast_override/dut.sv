package p;
  typedef enum logic [2:0] { N0, N1, N2 } e_t;
  typedef struct packed { e_t e; logic [3:0] x; } s_t;
endpackage
module c import p::*; #(parameter s_t A [2] = '{'{e: N1, x: 4'd1}, '{e: N2, x: 4'd2}}) (input logic i, output s_t o);
  assign o = A[i];
endmodule
module dut import p::*; (input logic i, output s_t o);
  c #(.A('{'{e: e_t'('0), x: 4'd7}, '{e: N2, x: 4'd2}})) u (.i(i), .o(o));
endmodule
