module sub #(parameter int W = 2) (output logic [3:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [2**W-1:0] map_t;
  function automatic map_t f();
    map_t ret = '0;
    ret[1] = 4'd3;
    return ret;
  endfunction
  localparam map_t T = f();
  assign o = T[1];
endmodule
module dut (output logic [3:0] o1, output logic [3:0] o2, output logic [3:0] o3);
  sub #(.W(2)) u1 (.o(o1));
  sub #(.W(3)) u2 (.o(o2));
  sub u3 (.o(o3));
endmodule
