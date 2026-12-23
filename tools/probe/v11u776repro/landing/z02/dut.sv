package q;
  typedef logic [3:0] nib_t;
  function automatic nib_t n(nib_t a, nib_t b = 4'hA, int sh = 1);
    return (a ^ b) << sh;
  endfunction
  function automatic real r(real a, real s = 1.5);
    return a * s;
  endfunction
  function automatic string s(string a, string b = "x");
    return {a, b};
  endfunction
endpackage
package p;
  import q::nib_t;
  function automatic nib_t a1(nib_t x);
    return q::n(x);
  endfunction
  function automatic nib_t a2(nib_t x);
    return q::n(x, 4'h3);
  endfunction
  function automatic nib_t a3(nib_t x);
    for (int i = 0; i < 2; i++) begin
      if (x[i]) return q::n(x);
    end
    return nib_t'(q::n(x)) | q::n(.a(x));
  endfunction
  function automatic real a4(real x);
    return q::r(x) + q::r(x, 2.0);
  endfunction
  function automatic string a5(string x);
    return q::s(x);
  endfunction
  function automatic void a6(output nib_t y);
    y = q::n(4'h1);
    return;
  endfunction
endpackage
module leaf #(
    parameter int W = 4
) (
    input logic [W-1:0] d,
    output logic [W-1:0] o
);
  assign o = (p::a1(d[3:0]));
endmodule
module top;
  logic [3:0] d, o0, o1;
  for (genvar i = 0; i < 2; i++) begin : g
    logic [3:0] t;
    assign t = (q::n(d));
  end
  leaf u0 (
      .d(d),
      .o(o0)
  );
  leaf #(
      .W(4)
  ) u1 (
      .d(d),
      .o(o1)
  );
  initial $display(p::a2(d), p::a3(d), p::a4(1.0), p::a5("y"));
endmodule
