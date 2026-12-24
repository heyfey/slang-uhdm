package pk;
  function automatic int g(int a);
    int t;
    t = a + 1;
    return t;
  endfunction
endpackage
module sub #(parameter int N = 2) (output logic [15:0] o);
  function automatic int f();
    int b;
    b = 2;
    return b;
  endfunction
  function automatic logic [3:0] h(input logic [3:0] x);
    logic [3:0] r;
    r = x;
    return r;
  endfunction
  localparam logic [7:0] P = f();
  localparam logic [15:0] Q = pk::g(N);
  localparam bit [3:0] R = h(4'd3);
  localparam logic signed [7:0] S = f();
  localparam int T = f();
  assign o = P + Q + R + S + T;
endmodule
module top(output logic [15:0] a, output logic [15:0] b, output logic [15:0] c);
  sub u0 (.o(a));
  sub #(.N(5)) u1 (.o(b));
  sub u2 (.o(c));
endmodule
