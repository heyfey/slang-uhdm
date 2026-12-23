module sub #(parameter int W = 4) (input logic [3:0] i, output logic [3:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [2**W-1:0] map_t;
  function automatic map_t f();
    map_t ret;
    ret = 0;
    ret[1] = 3;
    return ret;
  endfunction
  localparam map_t T = f();
  assign o = T[i];
endmodule
module dut (input logic [3:0] i, output logic [3:0] o1, output logic [3:0] o2, output logic [3:0] o3);
  sub u1 (.i(i), .o(o1));
  sub u2 (.i(i), .o(o2));
  sub u3 (.i(i), .o(o3));
endmodule
