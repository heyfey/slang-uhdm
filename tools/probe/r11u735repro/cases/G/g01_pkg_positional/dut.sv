package p;
  typedef struct packed { logic m; logic [255:0] x; logic n; } s_t;
  parameter s_t C = '{1'b0, 256'h5, 1'b1};
endpackage
module pd #(parameter int N = 1, parameter p::s_t L [N] = '{p::C}) (output logic [257:0] o);
  assign o = L[0];
endmodule
module dut (output logic [257:0] o);
  pd u (.o(o));
endmodule
