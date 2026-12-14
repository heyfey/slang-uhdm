package p;
  parameter logic [71:0] A = 72'h4c_5254_435f_434C_3801;
  parameter logic [15:0] B = 16'h0001;
  typedef struct packed { logic m; logic [255:0] x; logic n; } s_t;
  parameter s_t C = '{m: 1'b0, x: 256'({A, B}), n: 1'b1};
endpackage
typedef struct packed { logic a; p::s_t s; } t2_t;
module pd #(parameter int N = 1, parameter t2_t L = '{a: 1'b1, s: p::C}) (output logic [258:0] o);
  assign o = L;
endmodule
module dut (output logic [258:0] o);
  pd u (.o(o));
endmodule
