package p;
  parameter int PW = 6;
  typedef logic [PW-1:0] pv_t;
  typedef logic [3:0][PW-1:0] pm_t;
  typedef bit pb_t;
endpackage
module leaf #(parameter int W = 8) (input logic [W-1:0] a, output logic [W-1:0] b);
  typedef logic [W-1:0] box_t;
  typedef logic [W/2-1:0] half_t;
  typedef logic [1:0][W-1:0] two_t;
  box_t top_local;
  assign top_local = a;
  for (genvar i = 0; i < 2; i++) begin : g
    box_t x;
    half_t h;
    two_t t;
    p::pv_t pv;
    p::pm_t pm;
    p::pb_t pb;
    box_t y = '0;
    assign x = top_local;
    assign h = x[W/2-1:0];
    assign t = {x, x};
    assign pv = x[p::PW-1:0];
    assign pm = {4{pv}};
    assign pb = x[0];
  end
  if (W > 4) begin : big
    box_t z;
    assign z = g[1].x;
  end
  assign b = g[0].x ^ g[1].y;
endmodule
module dut (input logic [7:0] a, input logic [15:0] c, output logic [7:0] b, output logic [15:0] d);
  leaf u0 (.a(a), .b(b));
  leaf #(.W(16)) u1 (.a(c), .b(d));
endmodule
