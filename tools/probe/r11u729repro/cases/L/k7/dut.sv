module sub #(parameter int W = 4) (output logic [4*(2**W)-1:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [2**W-1:0] map_t;
  function automatic map_t f();
    map_t r;
    r = 0;
    for (int i = 0; i < 4; i++) r[i] = 4'(i);
    return r;
  endfunction
  localparam map_t P = f();
  assign o = P;
endmodule
module dut (output logic [63:0] o1, output logic [63:0] o2, output logic [63:0] o3);
  sub u1 (.o(o1));
  sub u2 (.o(o2));
  sub u3 (.o(o3));
endmodule
