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
    for (int i = 0;
    i < 8;
    i++) begin if (i == 5) break;
    s[i] = (g(i) > k);
    end
    return s;
  endfunction
endpackage
module top (output logic [7:0] o);
  localparam logic [7:0] A = pk::f(2);
  assign o = A;
endmodule
