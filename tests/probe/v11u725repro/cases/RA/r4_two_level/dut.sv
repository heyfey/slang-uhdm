package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t CC [2] = '{'{a: 4'h1, b: 4'h2}, '{a: 4'h3, b: 4'h4}};
endpackage
module c #(parameter p::s_t Y [2] = '{default: '0}) (output logic [3:0] o);
  assign o = Y[0].a;
endmodule
module mid #(parameter p::s_t Z [2] = '{default: '0}) (output logic [3:0] o);
  c #(.Y(Z)) u (.o(o));
endmodule
module dut #(parameter p::s_t X [2] = p::CC) (output logic [3:0] o);
  mid #(.Z(X)) m (.o(o));
endmodule
