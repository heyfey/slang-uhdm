package p;
  parameter int W = 4;
endpackage
module top import p::*; (input logic s, input logic j, input logic c, input logic [3:0] d, output logic [15:0] o);
  typedef struct packed {logic v; logic [1:0][7:0] k;} e_t;
  function automatic logic [15:0] f(input logic s, input logic j, input logic c, input logic [3:0] d);
    e_t [1:0] w;
    w = '0;
    w[s].k[j][c*W +: W] = d;
    return w[0].k;
  endfunction
  assign o = f(s, j, c, d);
endmodule
