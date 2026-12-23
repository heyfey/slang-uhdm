// pass 786 grid S: s04 with the localparam initialized from another one
module m(output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  localparam bit [63:0] R = 64'h4;
  localparam bit [63:0] Q = R;
  assign o = f(Q);
endmodule
