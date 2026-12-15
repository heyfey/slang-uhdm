package p;
  parameter int PW = 6;
  typedef logic signed [PW-1:0] sv_t;
endpackage
module dut (input logic [5:0] a, output logic [5:0] b);
  for (genvar i = 0; i < 2; i++) begin : g
    p::sv_t v;
    assign v = a;
  end
  assign b = g[0].v ^ g[1].v;
endmodule
