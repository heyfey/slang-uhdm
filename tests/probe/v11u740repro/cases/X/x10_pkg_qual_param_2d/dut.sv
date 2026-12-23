package p;
  parameter int PW = 6;
  typedef logic [1:0][PW-1:0] pv_t;
endpackage
module dut (input logic [11:0] a, output logic [11:0] b);
  for (genvar i = 0; i < 2; i++) begin : g
    p::pv_t v;
    assign v = a;
  end
  assign b = g[0].v ^ g[1].v;
endmodule
