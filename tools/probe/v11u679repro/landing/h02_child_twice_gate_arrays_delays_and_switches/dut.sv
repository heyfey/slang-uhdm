module ch #(parameter P = 1)(input wire [1:0] x, input wire [1:0] y, input wire en,
                             output wire [1:0] o, inout wire p, inout wire q, output wire r);
  and #(P) g[1:0](o, x & y, y | x);
  tranif1 t1(p, q, en & x[0]);
  rtranif0 t2(p, q, ~en);
  nmos m1(r, x[0] ^ y[0], en ? x[1] : y[1]);
  pullup (strong1) pu(p);
endmodule
module top(input wire [1:0] x, input wire [1:0] y, input wire en,
           output wire [1:0] o0, output wire [1:0] o1, inout wire p, inout wire q,
           output wire r0, output wire r1);
  ch c0(.x(x), .y(y), .en(en), .o(o0), .p(p), .q(q), .r(r0));
  ch #(.P(2)) c1(.x(y), .y(x), .en(~en), .o(o1), .p(p), .q(q), .r(r1));
endmodule
