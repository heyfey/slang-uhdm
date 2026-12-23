package pk;
  typedef logic [3:0] v_t;
  function automatic v_t f(int unsigned n);
    automatic v_t r;
    r = n + 1;
    return r;
  endfunction
endpackage
module m (output logic [3:0] o);
  localparam pk::v_t X = pk::f(3);
  assign o = '0;
endmodule
module top (output logic [3:0] o1, o2, o3);
  m a (.o(o1));
  m b (.o(o2));
  m c (.o(o3));
endmodule
