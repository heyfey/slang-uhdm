package pk;
  function automatic logic [3:0] g(int unsigned i);
    return i + 1;
  endfunction
  function automatic logic [3:0] r(int unsigned n);
    if (n == 0) return 4'd0;
    return r(n - 1) + 4'd2;
  endfunction
  function automatic logic [7:0] f(int unsigned k);
    automatic logic [7:0] s;
    s = '0;
    s[3:0] = g(k);
    s[7:4] = g(k+2);
    return s;
  endfunction
endpackage
module top (output logic [7:0] o);
  localparam logic [7:0] A = pk::f(2);
  assign o = A;
endmodule
