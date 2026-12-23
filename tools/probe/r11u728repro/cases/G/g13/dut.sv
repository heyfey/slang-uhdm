package p;
  parameter logic [71:0] A = 72'h4c_5254_435f_434C_3801;
  parameter logic [15:0] B = 16'h0001;
  typedef struct packed { logic m; logic [255:0] x; logic n; } s_t;
  parameter s_t C = '{m: 1'b0, x: 256'({A, B}), n: 1'b1};
  function automatic s_t f(s_t c); f = c; f.m = 1'b1; endfunction
endpackage
module dut (output logic [257:0] o);
  localparam p::s_t L = p::f(p::C);
  assign o = L;
endmodule
