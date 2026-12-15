package p;
  parameter int PW = 6;
  typedef bit pb_t;
endpackage
module dut (input logic [5:0] a, output logic b);
  for (genvar i = 0; i < 2; i++) begin : g
    p::pb_t v;
    assign v = a[i];
  end
  assign b = g[0].v ^ g[1].v;
endmodule
