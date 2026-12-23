package p;
  parameter int PW = 6;
  typedef logic [PW-1:0] pv_t;
endpackage
module dut import p::*; (input logic [5:0] a, output logic [5:0] b);
  for (genvar i = 0; i < 2; i++) begin : g
    pv_t v;
    assign v = a;
  end
  assign b = g[0].v ^ g[1].v;
endmodule
