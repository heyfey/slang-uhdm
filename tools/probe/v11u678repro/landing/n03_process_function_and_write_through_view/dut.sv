interface T;
  logic a;
  logic r;
  function automatic logic f(input logic x);
    return x ^ a;
  endfunction
endinterface
interface I(T t);
  logic b;
endinterface
module ch(I i, input logic clk, output logic o, output logic p);
  always_comb begin
    o = i.t.f(i.b);
  end
  always_ff @(posedge clk) i.t.r <= i.b;
  assign p = i.t.r;
endmodule
module top(input logic clk, output logic o, output logic p);
  T t0();
  I i0(.t(t0));
  ch c(.i(i0), .clk(clk), .o(o), .p(p));
endmodule
