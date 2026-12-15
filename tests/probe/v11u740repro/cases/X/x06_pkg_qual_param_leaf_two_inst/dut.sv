package p;
  parameter int PW = 6;
  typedef logic [PW-1:0] pv_t;
endpackage
module leaf (input logic [5:0] a, output logic [5:0] b);
  for (genvar i = 0; i < 2; i++) begin : g
    p::pv_t v;
    assign v = a;
  end
  assign b = g[0].v ^ g[1].v;
endmodule
module dut (input logic [5:0] a, output logic [5:0] b, output logic [5:0] c);
  leaf u0 (.a(a), .b(b));
  leaf u1 (.a(a), .b(c));
endmodule
