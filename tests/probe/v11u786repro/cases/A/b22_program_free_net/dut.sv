module m(output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  localparam int Q = 6;
  wire [31:0] w;
  assign w = f(Q);
  assign o = w;
endmodule
