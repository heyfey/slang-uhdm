package pk;
  typedef logic [3:0] v_t;
  function automatic v_t f(int unsigned n);
    automatic v_t r;
    r = n + 1;
    return r;
  endfunction
endpackage
module top import pk::*; (output logic [3:0] o);
  localparam v_t X = f(3);
  assign o = '0;
endmodule
