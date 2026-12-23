package p;
  parameter logic [71:0] A = 72'h4c_5254_435f_434C_3801;
  parameter logic [15:0] B = 16'h0001;
  typedef struct packed { logic [1:0] a; } sub_t;
  typedef struct packed { logic m; logic [31:0] x; sub_t n; } s_t;
  parameter s_t C = '{m: 1'b0, x: 256'({A, B}), n: '{a: 2'd1}};
  parameter s_t C2 = '{m: 1'b0, x: 32'h5, n: '{a: 2'd1}};
endpackage
module pd #(parameter int N = 1, parameter p::s_t L [N] = '{p::C2}) (output logic [34:0] o);
  assign o = L[0];
endmodule
module dut (output logic [34:0] o);
  pd u (.o(o));
endmodule
