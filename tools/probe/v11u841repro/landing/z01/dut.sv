module sub #(parameter int W = 4) (
  input  logic [W-1:0] a,
  input  logic [W-1:0] b,
  input  logic         en,
  output logic [W-1:0] y
);
  assign y = en ? a + b : '0;
endmodule
module top #(parameter int P = 3, parameter logic [7:0] K = 8'h5a) (
  input  logic [7:0] x,
  output logic [7:0] y0, y1, y2, y3
);
  localparam int L = P + 5;
  sub #(.W(8)) u0 (.a(x), .b(8'd1 + 8'd2), .en(1'b1), .y(y0));
  sub #(.W(L)) u1 (.a(x), .b(K), .en(P > 2), .y(y1));
  sub #(.W(L)) u2 (.a(x & K), .b({4'h3, 4'(P)}), .en(|K), .y(y2));
  sub #(.W(8)) u3 (.a(x), .b(8'($clog2(L))), .en(L == 8), .y(y3));
endmodule
