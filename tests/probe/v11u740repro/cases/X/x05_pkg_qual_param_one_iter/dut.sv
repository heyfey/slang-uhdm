package p;
  parameter int PW = 6;
  typedef logic [PW-1:0] pv_t;
endpackage
module dut (input logic [5:0] a, output logic [5:0] b);
  for (genvar i = 0; i < 1; i++) begin : g
    p::pv_t v;
    assign v = a;
  end
  assign b = g[0].v ^ g[0].v;
endmodule
