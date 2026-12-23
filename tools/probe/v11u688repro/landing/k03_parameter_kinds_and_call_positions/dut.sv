package pk;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } st_t;
  localparam logic [7:0] T [2] = '{8'h98, 8'hf3};
  localparam logic [7:0] V = 8'h5a;
  localparam st_t S = '{hi: 4'h1, lo: 4'h2};
  localparam int N = 3;
  parameter logic [7:0] PT [2] = '{8'h11, 8'h22};
  function automatic logic [7:0] f(logic [7:0] b, logic [7:0] m [2]);
    return b ^ m[0] ^ m[1];
  endfunction
  function automatic logic [7:0] g(logic [7:0] b, logic [7:0] m);
    return b ^ m;
  endfunction
  function automatic logic [7:0] h(logic [7:0] b, st_t s);
    return b ^ s;
  endfunction
  function automatic logic [7:0] k(logic [7:0] b, int n);
    return b + 8'(n);
  endfunction
endpackage
module dut import pk::*; #(parameter logic [7:0] MT [2] = '{8'h01, 8'h02})
  (input logic [7:0] d, output logic [7:0] o [12]);
  localparam logic [7:0] LT [2] = T;
  assign o[0] = f(d, T);
  assign o[1] = g(d, V);
  assign o[2] = h(d, S);
  assign o[3] = k(d, N);
  assign o[4] = f(d, PT);
  assign o[5] = f(d, MT);
  assign o[6] = f(d, LT);
  assign o[7] = f(d, pk::T);
  assign o[8] = f(V, T);
  assign o[9] = f(d, T) ^ g(d, V);
  wire [7:0] nd = f(d, T);
  assign o[10] = nd;
  always_comb o[11] = f(d, T);
endmodule
module top(input logic [7:0] d, output logic [7:0] a [12], output logic [7:0] b [12]);
  dut u0(d, a);
  dut #(.MT('{8'h0f, 8'hf0})) u1(d, b);
endmodule
