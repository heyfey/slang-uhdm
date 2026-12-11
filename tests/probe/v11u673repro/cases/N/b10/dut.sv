typedef struct packed { logic [1:0] x; logic [1:0] y; } s_t;
function automatic void g(output logic [3:0] o, input logic [3:0] i);
  o = i;
endfunction
task automatic tk(output logic [3:0] o, input logic [3:0] i);
  o = i;
endtask
function automatic logic [3:0] h(input logic [3:0] i);
  return i;
endfunction
function automatic void f(output logic [3:0] r, input logic [3:0] a);
  logic [3:0] t;
  if (a[0]) begin : nb
    g(t, a);
  end
  r = t;
endfunction
module top(input logic [3:0] a, output logic [3:0] r);
  logic [3:0] m;
  always_comb begin r = 0; end
  initial f(r, a);
endmodule
