package pr;
  parameter int N = 4;
  parameter int W = 8;
endpackage
package pk;
  localparam int unsigned NC = pr::N;
  localparam int unsigned DW = pr::W;
  typedef enum logic [2:0] {Idle = 3'b000, Run = 3'b001} st_e;
  typedef struct packed { logic [DW-1:0] lo; logic [1:0][DW-1:0] hi; } in_t;
  typedef struct packed {
    logic [7:0]          a;
    logic [NC-1:0][15:0] b;
    st_e  [NC-1:0]       c;
    in_t                 n;
    in_t  [NC-1:0]       na;
  } s_t;
  parameter s_t D = '{a: 8'h3, b: '0, c: {NC{Idle}}, n: '0, na: '0};
  parameter s_t E = '{a: 8'h1, b: {NC{16'h2}}, c: {NC{Run}}, n: '{lo: '1, hi: '0}, na: '0};
endpackage
module child import pk::*; #(parameter s_t P = D) (input logic [1:0] s, output logic [15:0] o [8]);
  assign o[0] = {6'h0, D.b[0][1:0], D.a};
  assign o[1] = D.b[1] | {8'h0, D.a};
  assign o[2] = {13'h0, D.c[2]} + 16'd1;
  assign o[3] = {8'h0, D.n.lo} ^ {8'h0, D.n.hi[1]};
  assign o[4] = {8'h0, D.na[3].lo} & D.b[NC-1];
  assign o[5] = P.b[0] | {8'h0, P.a};
  assign o[6] = E.b[s] + D.b[s];
  assign o[7] = D.b[0];
endmodule
module dut (input logic [1:0] s, output logic [15:0] o0 [8], output logic [15:0] o1 [8], output logic [15:0] o2 [2][8], output logic [15:0] q);
  child u0 (.s(s), .o(o0));
  child #(.P(pk::E)) u1 (.s(s), .o(o1));
  for (genvar g = 0; g < 2; g++) begin : gl
    child u (.s(s), .o(o2[g]));
  end
  assign q = pk::D.b[1] | {8'h0, pk::E.a};
endmodule
