// pass 786 grid S: s05 in a child whose hex default is overridden by an unsized decimal
module sub #(parameter bit [63:0] P = 64'h6) (output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  assign o = f(P);
endmodule
module m(output logic [31:0] o);
  sub #(.P(4)) u (.o(o));
endmodule
