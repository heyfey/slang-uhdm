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
  if (0) begin : no
    sub u1 (.o(a));
  end else begin : yes
    sub u2 (.o(a));
  end
  assign b = '0;
endmodule
