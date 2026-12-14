package p;
  parameter logic [71:0] A = 72'h4c_5254_435f_434C_3801;
  parameter logic [15:0] B = 16'h0001;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } sub_t;
  typedef struct packed { logic m; logic [255:0] x; sub_t s; logic n; } s_t;
  parameter s_t C = '{m: 1'b0, x: 256'(A) + 256'd1, s: '{a: 4'h1, b: 4'h2}, n: 1'b1};
endpackage
module pd #(parameter int N = 1, parameter p::s_t L [N] = '{p::C}) (output logic [265:0] o);
  assign o = L[0];
endmodule
module dut (output logic [265:0] o);
  pd u (.o(o));
endmodule
