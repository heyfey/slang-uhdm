package p;
  parameter int PW = 6;
  typedef logic [PW-1:0] pv_t;
endpackage
module dut (input logic [5:0] a, output logic [5:0] b);
  if (1) begin : g
    p::pv_t v;
    assign v = a;
  end
  assign b = g.v;
endmodule
