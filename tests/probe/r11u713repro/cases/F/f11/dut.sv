package pk;
  typedef logic [3:0] v_t;
  function automatic v_t f(int unsigned n);
    automatic v_t r;
    r = '0;
    for (int unsigned i = 0; i < 4; i++)
      r = r + (i < n);
    return r;
  endfunction
endpackage
module top (output logic [3:0] o);
  localparam pk::v_t X = pk::f(3);
  assign o = '0;
endmodule
