package pk;
  typedef struct packed { logic a; logic [1:0] b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
endpackage
module gch #(parameter int N = 2) (input logic [N*3-1:0] d, output pk::s_t [N-1:0] o);
  pk::s_t [N-1:0] q;
  assign q = d;
  assign o = q;
endmodule
module child #(parameter int N = 2) (
  input  logic [5:0] d,
  input  pk::s_t [1:0] si,
  output pk::s_t o0,
  output pk::s_t [1:0] o1,
  output pk::s_t [1:0][2:0] o2,
  output pk::e_t [1:0] o3,
  output pk::s_t [N-1:0] o4,
  output pk::s_t [1:0] o5,
  output pk::s_t [N-1:0] o6,
  output pk::s_t [1:0] o7,
  output logic [1:0] sa);
  assign o0 = d[2:0];
  assign o1 = d;
  assign o2 = {3{d}};
  assign o3 = d[3:0];
  for (genvar i = 0; i < N; i++) begin : g
    assign o4[i] = d[i*3+:3];
  end
  always_comb o5 = si;
  gch #(.N(N)) u (.d(d[N*3-1:0]), .o(o6));
  assign o7[0] = si[1];
  assign o7[1] = si[0];
  assign sa = {si[1].a, si[0].a};
endmodule
module mid (input logic [5:0] d, input pk::s_t [1:0] si,
            output pk::s_t [1:0] o1, output pk::s_t [1:0][2:0] o2, output logic [8:0] rest);
  pk::s_t o0;
  pk::e_t [1:0] o3;
  pk::s_t [1:0] o4, o5, o6, o7;
  logic [1:0] sa;
  child u (.d, .si, .o0, .o1, .o2, .o3, .o4, .o5, .o6, .o7, .sa);
  assign rest = {o0, o3, sa} ^ {o4[0], o5[0], o6[0]} ^ {o7[1], o7[0], o4[1]};
endmodule
module top (input logic [5:0] d, input pk::s_t [1:0] si,
            output pk::s_t [1:0] a1, b1, output pk::s_t [1:0][2:0] a2, b2,
            output logic [8:0] ra, rb, output pk::s_t c4);
  mid ma (.d, .si, .o1(a1), .o2(a2), .rest(ra));
  mid mb (.d(~d), .si, .o1(b1), .o2(b2), .rest(rb));
  child #(.N(1)) uc (.d, .si, .o0(), .o1(), .o2(), .o3(), .o4(c4), .o5(), .o6(), .o7(), .sa());
endmodule
