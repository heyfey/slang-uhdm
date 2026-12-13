package pk;
  typedef logic [3:0] v_t;
  function automatic v_t f(int unsigned n);
    automatic v_t r;
    r = n + 1;
    return r;
  endfunction
endpackage
module top #(parameter bit E = 1) (output logic [3:0] o);
  if (E) begin : g
    localparam pk::v_t X = pk::f(3);
  end
  assign o = '0;
endmodule
