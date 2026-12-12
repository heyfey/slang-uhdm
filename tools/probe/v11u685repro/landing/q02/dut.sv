package pk;
  typedef logic [7:0] p_t;
endpackage
interface inner #(parameter int W = 4);
  typedef logic [W-1:0] n_t;
  n_t n;
endinterface
interface bif #(parameter int W = 8);
  typedef logic [W-1:0] a_t;
  pk::p_t pv;
  a_t top_v;
  if (W == 8) begin : g
    a_t gv;
    typedef logic [W-1:0] g_t;
    g_t gw;
  end
  for (genvar k = 0; k < 2; k++) begin : f
    a_t fv;
  end
  inner #(.W(W / 2)) in ();
  function automatic a_t get(); return top_v; endfunction
  always_comb begin
    a_t loc;
    loc = top_v;
    pv = loc;
  end
endinterface
module mod #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  typedef logic [W-1:0] a_t;
  a_t v;
  assign v = i;
  assign o = v;
endmodule
module dut (input logic [7:0] i, output logic [7:0] o, output logic [7:0] m);
  bif u0();
  bif u1();
  assign u0.top_v = i;
  assign u1.top_v = ~i;
  assign u0.in.n = i[3:0];
  assign o = u0.pv ^ u1.get();
  mod m0 (.i(i), .o(m));
endmodule
