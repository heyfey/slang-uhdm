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
    automatic int i;
    s = '0;
    i = 0;
    do begin s[4*i +: 4] = g(i + k);
    i++;
    end while (i < 2);
    return s;
  endfunction
endpackage
module top (output logic [7:0] o);
  localparam logic [7:0] A = pk::f(2);
  assign o = A;
endmodule
