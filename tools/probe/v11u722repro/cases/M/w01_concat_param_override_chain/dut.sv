package pk;
  parameter logic [7:0] PC = {4'hC, 4'h3};
  parameter logic [15:0] PW = {8'hA5, {2{4'h9}}};
  parameter logic signed [7:0] PS = {1'b1, 7'd5};
endpackage
module leaf #(
  parameter logic [7:0]  P = 8'h00,
  parameter logic [3:0]  N = 4'h0,
  parameter logic [11:0] Wd = 12'h000,
  parameter logic signed [7:0] S = 8'sh00,
  parameter int I = 0
) (output logic [7:0] o, output logic [3:0] n, output logic [11:0] w, output logic signed [7:0] s, output int i);
  assign o = P;
  assign n = N;
  assign w = Wd;
  assign s = S;
  assign i = I;
endmodule
module mid #(parameter logic [7:0] C = {4'h1, 4'h2}, parameter logic [7:0] L = 8'h77)
  (output logic [7:0] o [3], output logic [3:0] n, output logic [11:0] w, output logic signed [7:0] s, output int i);
  localparam logic [7:0] LC = {C[3:0], 4'hF};
  localparam logic [7:0] LL = {2{4'h6}};
  leaf #(.P(C), .N(C), .Wd(C), .S(C), .I(C)) by_header (.o(o[0]), .n(n), .w(w), .s(s), .i(i));
  leaf #(.P(LC)) by_local (.o(o[1]), .n(), .w(), .s(), .i());
  leaf #(.P(L), .N(LL)) by_plain (.o(o[2]), .n(), .w(), .s(), .i());
endmodule
module top (output logic [7:0] a [3], b [3], c [3], d, e, f, output logic [3:0] n, output logic [11:0] w,
            output logic signed [7:0] s, output int i);
  mid m_default (.o(a), .n(n), .w(w), .s(s), .i(i));
  mid #(.C({4'hA, 4'hB})) m_concat (.o(b), .n(), .w(), .s(), .i());
  mid #(.C(8'h55), .L(pk::PC)) m_literal (.o(c), .n(), .w(), .s(), .i());
  leaf #(.P(pk::PC), .Wd(pk::PW), .S(pk::PS)) by_pkg (.o(d), .n(), .w(), .s(), .i());
  leaf #(.P(pk::PW), .I(pk::PS)) by_pkg_wide (.o(e), .n(), .w(), .s(), .i());
  leaf by_none (.o(f), .n(), .w(), .s(), .i());
endmodule
