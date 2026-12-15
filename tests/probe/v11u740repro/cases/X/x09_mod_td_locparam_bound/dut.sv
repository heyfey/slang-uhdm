package p;
  parameter int PW = 6;
endpackage
module dut (input logic [5:0] a, output logic [5:0] b);
  localparam int PW = 6;
  typedef logic [PW-1:0] pv_t;
  for (genvar i = 0; i < 2; i++) begin : g
    pv_t v;
    assign v = a;
  end
  assign b = g[0].v ^ g[1].v;
endmodule
