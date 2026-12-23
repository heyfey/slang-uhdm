package pk;
  localparam int unsigned N = 4;
  typedef logic [N-1:0] v_t;
  function automatic v_t f(int unsigned n);
    automatic v_t r;
    r = '0;
    for (int unsigned i = 0; i < N; i++)
      r[i] = (i < n);
    return r;
  endfunction
endpackage
module top (output logic [3:0] o);
  localparam pk::v_t X = pk::f(3);
  assign o = X;
endmodule
