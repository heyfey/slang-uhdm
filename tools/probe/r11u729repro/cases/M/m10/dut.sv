module sub #(parameter int W = 4) (output logic [4*W-1:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [W-1:0] map_t;
  function automatic map_t f();
    map_t r;
    r = 0;
    return r;
  endfunction
  localparam map_t P = 5;
  map_t v;
  assign v = f();
  assign o = v ^ P;
endmodule
module dut (output logic [15:0] o1, output logic [11:0] o2);
  sub u1 (.o(o1));
  sub #(.W(3)) u2 (.o(o2));
endmodule
