// pass 786 grid S: s15 in a child whose int parameter `= 4` is overridden by `6`
module sub #(parameter int P = 4) (output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  assign o = f(P);
endmodule
module m(output logic [31:0] o);
  sub #(.P(6)) u (.o(o));
endmodule
