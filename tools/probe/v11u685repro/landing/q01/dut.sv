interface bif #(parameter int W = 8);
  typedef logic [W-1:0] a_t;
  typedef logic [7:0] c_t;
  typedef logic signed [W-1:0] s_t;
  typedef logic [1:0][W/2-1:0] d_t;
  typedef bit [W-1:0] b_t;
  a_t a, a2;
  c_t c;
  s_t s;
  d_t d;
  b_t b;
  a_t arr [2];
  modport mp (input a, output c);
endinterface
module ch (bif p, output logic [7:0] q);
  assign q = p.a[7:0] ^ p.c;
endmodule
module dut (input logic [15:0] i, output logic [7:0] q [4]);
  bif u0();
  bif #(.W(16)) u1();
  bif #(.W(8)) ua [2] ();
  assign u0.a = i[7:0];
  assign u0.a2 = u0.a;
  assign u0.c = i[15:8];
  assign u0.s = i[7:0];
  assign u0.d = i[7:0];
  assign u0.b = i[7:0];
  assign u0.arr[0] = u0.d;
  assign u1.a = i;
  assign u1.c = i[7:0];
  assign ua[0].a = i[7:0];
  assign ua[1].a = i[15:8];
  assign ua[0].c = 8'h1;
  assign ua[1].c = 8'h2;
  ch c0 (.p(u0), .q(q[0]));
  ch c1 (.p(u1), .q(q[1]));
  ch c2 (.p(ua[0]), .q(q[2]));
  ch c3 (.p(ua[1]), .q(q[3]));
endmodule
