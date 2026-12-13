package pk;
  typedef logic [3:0] v_t;
  function automatic v_t f(int unsigned n);
    automatic v_t r;
    r = n + 1;
    return r;
  endfunction
endpackage
module mid #(parameter pk::v_t P = '0) (output logic [3:0] o);
  assign o = P;
endmodule
module top (output logic [3:0] o);
  localparam pk::v_t X = pk::f(3);
  mid #(.P(X)) m (.o);
endmodule
