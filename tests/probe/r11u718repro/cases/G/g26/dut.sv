package pk;
  typedef logic signed [7:0] v_t;
  function automatic v_t f(int n);
    automatic v_t r;
    r = n - 5;
    return r;
  endfunction
endpackage
module top (output logic [3:0] o);
  localparam pk::v_t X = pk::f(3);
  assign o = '0;
endmodule
