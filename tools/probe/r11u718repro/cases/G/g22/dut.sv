package pk;
  typedef int unsigned u_t;
  function automatic u_t f(int unsigned n);
    automatic u_t r;
    r = n + 1;
    return r;
  endfunction
endpackage
module top (output logic [3:0] o);
  localparam pk::u_t X = pk::f(3);
  assign o = '0;
endmodule
