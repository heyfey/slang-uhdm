// pass 786 grid S: s04 with a sized decimal initializer `64'd4`
module m(output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  localparam bit [63:0] Q = 64'd4;
  assign o = f(Q);
endmodule
