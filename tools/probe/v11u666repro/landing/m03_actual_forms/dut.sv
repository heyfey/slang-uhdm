module top(input logic [3:0] x, input logic [3:0] y, output logic [7:0] o [4]);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  function automatic s_t f(input logic [3:0] p, input logic [3:0] q);
    s_t r;
    r.a = p;
    r.b = q;
    return r;
  endfunction
  localparam logic [3:0] P = 4'd9;
  assign o[0] = f(x[3:0], 4'd3);
  assign o[1] = f(x + y, {y[1:0], x[1:0]});
  assign o[2] = f('1, 'h2);
  assign o[3] = f(P, x);
endmodule
