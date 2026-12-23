package pk;
  parameter logic [3:0] PV = 4'd5;
  function automatic logic [3:0] pf(input logic [3:0] x, input logic [3:0] z);
    logic [3:0] acc = x & z;
    logic [3:0] m = 4'b0;
    int r = 0;
    m = m | acc;
    r = 3;
    return m ^ 4'(r);
  endfunction
endpackage
module leaf #(parameter logic [3:0] LP = 4'd3) (input logic [3:0] a, input logic [3:0] b, output logic [3:0] y [6]);
  logic [3:0] reg_v;
  wire [3:0] net_v = a ^ b;
  function automatic logic [3:0] f(input logic [3:0] x, input logic [3:0] z);
    logic [3:0] acc = x | z;
    logic [3:0] m = 4'b0;
    m = m | acc;
    return m;
  endfunction
  function automatic logic [3:0] outer(input logic [3:0] x, input logic [3:0] z);
    logic [3:0] t = 4'd1;
    t = f(x, z);
    t = t | 4'd2;
    return t;
  endfunction
  always_comb reg_v = a & b;
  localparam logic [3:0] FOLD = f(LP, 4'd1);
  localparam logic [3:0] PFOLD = pk::pf(pk::PV, LP);
  assign y[0] = f(a, b);
  assign y[1] = f(LP, 4'd2);
  assign y[2] = f(reg_v, net_v);
  assign y[3] = outer(a, LP);
  assign y[4] = pk::pf(a, pk::PV) ^ FOLD;
  assign y[5] = f(f(LP, LP), a[3:0]) ^ PFOLD;
endmodule
module dut (input logic [3:0] a, input logic [3:0] b, output logic [3:0] y0 [6], output logic [3:0] y1 [6], output logic [3:0] y2 [6]);
  leaf u0 (.a(a), .b(b), .y(y0));
  leaf #(.LP(4'd9)) u1 (.a(b), .b(a), .y(y1));
  if (1) begin : g
    leaf u2 (.a(a), .b(4'd1), .y(y2));
  end
endmodule
