package p;
  function automatic logic [3:0] f(input logic [3:0] x); return x + 1; endfunction
endpackage
interface ifc;
  import p::*;
  logic [3:0] v;
  function automatic logic [3:0] g(input logic [3:0] x); return f(x) ^ v; endfunction
  modport m (input v, import g);
endinterface
module c (ifc.m i, output logic [3:0] o);
  assign o = i.g(4'h1);
endmodule
module top (output logic [3:0] o);
  ifc i();
  c u(.i(i), .o(o));
  assign i.v = 4'h2;
endmodule
