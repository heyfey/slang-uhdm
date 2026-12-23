typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
function automatic s_t uf(input logic [3:0] p, input logic [3:0] q);
  s_t r;
  r.a = p;
  r.b = q;
  return r;
endfunction
function automatic logic [3:0] inc(input logic [3:0] v);
  return v + 4'd1;
endfunction
module top(input logic [3:0] x, input logic [3:0] y, output logic [7:0] o, output logic [7:0] o2);
  assign o = uf(x, y);
  assign o2 = uf(inc(x), inc(inc(y)));
endmodule
