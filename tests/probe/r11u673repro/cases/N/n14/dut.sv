function automatic void g(output logic [3:0] o, input logic [3:0] i);
  o = i;
endfunction
function automatic logic [3:0] h(input logic [3:0] i);
  return i;
endfunction
function automatic void f(output logic [3:0] r, input logic [3:0] a);
  logic [3:0] t;
  begin : blk g(t, a); end
  r = t;
endfunction
module top(input logic [3:0] a, output logic [3:0] r);
  always_comb f(r, a);
endmodule
