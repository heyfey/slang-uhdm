package p;
  parameter logic [71:0] A = 72'h4c_5254_435f_434C_3801;
  parameter logic [15:0] B = 16'h0001;
  typedef struct packed { logic m; logic [255:0] x; logic n; } s_t;
  parameter s_t C = '{m: 1'b0, x: 256'({A, B}), n: 1'b1};
endpackage
module pd #(parameter int N = 1, parameter p::s_t L [N] = '{p::C}) (output logic [257:0] o);
  assign o = L[0];
endmodule
module dut (output logic [257:0] o, output logic [257:0] o2, output logic [257:0] o3);
  pd u (.o(o));
  pd u2 (.o(o2));
  pd u3 (.o(o3));
endmodule
