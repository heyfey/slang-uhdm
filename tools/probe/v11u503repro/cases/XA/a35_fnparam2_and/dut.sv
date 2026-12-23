module top(output logic [7:0] o);
  typedef logic [7:0] a_t [4];
  function automatic a_t mk(int n);
    a_t r;
    for (int i = 0; i < 4; i++) r[i] = 8'(i * n);
    return r;
  endfunction
  localparam a_t L = mk(3);
  assign o = L[1] & L[2];
endmodule
