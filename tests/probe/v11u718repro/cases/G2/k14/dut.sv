package pk;
  typedef logic [3:0] v_t;
  function automatic v_t f(int unsigned n);
    automatic v_t r;
    r = n + 1;
    return r;
  endfunction
endpackage
module sub #(parameter int N = 3) (output logic [3:0] o);
  localparam pk::v_t X = pk::f(N);
  assign o = '0;
endmodule
module top (output logic [3:0] a, b);
  for (genvar k = 0; k < 3; k++) begin : g
    sub #(.N(k)) u (.o());
  end
  assign a = '0;
  assign b = '0;
endmodule
