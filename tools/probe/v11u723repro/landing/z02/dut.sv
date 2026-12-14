package p;
  parameter int N = 3;
  parameter int M = 8 / 4;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  typedef e_t [N-1:0] arr_t;
  typedef e_t [M:0] opb_t;
  typedef e_t [2:0] lit_t;
  typedef e_t [0:N-1] asc_t;
  typedef arr_t [1:0] two_t;
  typedef enum bit [2:0] { F0, F1 } f_t;
  typedef f_t [N-1:0] farr_t;
endpackage
package q;
  import p::*;
  typedef e_t [N-1:0] qarr_t;
endpackage
module imp_a import p::*; (input arr_t a, input opb_t b, input lit_t c, output arr_t y);
  arr_t v;
  assign v = a;
  assign y = {v[0], v[1], v[2]} ^ b ^ c;
endmodule
module imp_b import p::*; (input arr_t a, input asc_t s, output farr_t y);
  assign y = farr_t'({1'b0, a[2], 1'b0, a[1], 1'b0, a[0]}) ^ farr_t'(9'(s));
endmodule
module qual (input p::arr_t a, input p::two_t t, input q::qarr_t qa, output p::arr_t y);
  assign y = a ^ t[0] ^ t[1] ^ qa;
endmodule
module expl import p::arr_t; (input arr_t a, output arr_t y);
  assign y = a;
endmodule
module top (input p::arr_t a, input p::opb_t b, input p::lit_t c, input p::asc_t s, input p::two_t t, input q::qarr_t qa,
            output p::arr_t y0, y2, y3, y4, output p::farr_t y1);
  imp_a ia0 (.a(a), .b(b), .c(c), .y(y0));
  imp_b ib (.a(a), .s(s), .y(y1));
  qual qu (.a(a), .t(t), .qa(qa), .y(y2));
  expl ex (.a(a), .y(y3));
  imp_a ia1 (.a(a), .b(b), .c(c), .y(y4));
endmodule
