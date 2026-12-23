package pk;
  typedef logic [3:0] v_t;
  function automatic logic [3:0] f(int unsigned n);
    automatic logic [3:0] r;
    r = '0;
    for (int unsigned i = 0; i < 4; i++)
      r[i] = (i < n);
    return r;
  endfunction
endpackage
module top (output logic [3:0] o);
  localparam pk::v_t X = pk::f(3);
  assign o = X;
endmodule
