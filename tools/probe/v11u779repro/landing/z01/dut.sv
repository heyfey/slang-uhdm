module leaf #(
    parameter R = 4'b0,
    parameter S = 8'h5a,
    parameter logic [3:0] T = 4'b1010,
    parameter int N = 2
) (
    input  logic [3:0] a,
    input  logic [3:0] b,
    input  logic       c,
    output logic [7:0] o
);
  assign o[0] = (a[0] & b[0]) ^ R[0];
  assign o[1] = a[1] ^ b[1] ^ S[1] ^ R[1];
  assign o[2] = (c ? a[2] : b[2]) ^ T[2];
  assign o[3] = (N > 1 ? S[3] : R[3]) ^ a[3];
  assign o[4] = ~(a[0] ^ R[2]) | S[N];
  assign o[5] = (a[1] ~^ S[5]) ^ R[3];
  assign o[6] = {a[2], b[2]} == 2'b11 ? R[0] ^ S[6] : T[0] ^ b[3];
  assign o[7] = ^a ^ S[7] ^ (b[0] + R[1]);
endmodule
module top (
    input  logic [3:0] a,
    input  logic [3:0] b,
    input  logic       c,
    output logic [7:0] o0,
    output logic [7:0] o1
);
  leaf u0 (
      .a(a),
      .b(b),
      .c(c),
      .o(o0)
  );
  leaf #(
      .R(4'b1001),
      .S(8'hc3),
      .N(3)
  ) u1 (
      .a(a),
      .b(b),
      .c(c),
      .o(o1)
  );
endmodule
