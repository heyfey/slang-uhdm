module m(input logic [63:0] w, output logic [31:0] o);
  function automatic int f2(bit [63:0] a, bit [63:0] b);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); nn += b[0]; return nn;
  endfunction
  localparam int R = 'd1;
  assign o = f2(6, R);
endmodule
