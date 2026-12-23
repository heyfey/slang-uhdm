module sub #(parameter int W = 2, parameter int V = 3) (output logic [3:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [2**W-1:0] map_t;
  function automatic map_t f();
    map_t ret = '0;
    for (int i = 0; i < 2; i++) ret[i] = 4'(V);
    return ret;
  endfunction
  localparam map_t T = f();
  assign o = T[1];
endmodule
module dut (output logic [3:0] a, b, c);
  sub #(.W(1)) u1 (.o(a));
  sub #(.W(3)) u2 (.o(b));
  sub #(.W(2)) u3 (.o(c));
endmodule
