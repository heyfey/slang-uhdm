package pk;
  typedef logic [3:0] v_t;
  function automatic v_t f(int unsigned n);
    automatic v_t r;
    r = n + 1;
    return r;
  endfunction
endpackage
module top (output logic [3:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam pk::v_t X = pk::f(i);
  end
  assign o = '0;
endmodule
