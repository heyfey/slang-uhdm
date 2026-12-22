module m #(parameter bit P = 1, parameter int W = 9) (output logic [7:0] o);
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } pair_t;
  logic [7:0] arr [4];
  logic [15:0] vec;
  pair_t pr;
  assign arr[0] = (P) ? $clog2(W) : 7;
  assign arr[1] = (P) ? (4'd3 ^ 4'd6) : 8'd1;
  assign arr[2] = (P) ? (3 - 5) : 8'd2;
  assign arr[3] = (!P) ? 8'd3 : $bits(pair_t);
  assign vec[7:0] = (P) ? (2 + 3) : 8'd0;
  assign vec[15:8] = (P) ? {2'b10, 2'b01} : 8'd0;
  assign pr.hi = (P) ? $clog2(W + 1) : 4'd0;
  assign pr.lo = (P) ? (W < 12) : 4'd0;
  assign o = arr[0] ^ arr[1] ^ arr[2] ^ arr[3] ^ vec[7:0] ^ vec[15:8] ^ pr;
endmodule
module top (output logic [7:0] o [3]);
  m u_a (.o(o[0]));
  m #(.P(0)) u_b (.o(o[1]));
  m #(.W(33)) u_c (.o(o[2]));
endmodule
