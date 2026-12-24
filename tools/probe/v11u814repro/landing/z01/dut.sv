module leaf #(parameter int W = 4) (input logic [W-1:0] a, input logic [5:0] b, output logic [W-1:0] y);
  assign y = a ^ {b[1:0], {(W-2){1'b0}}};
endmodule
module mid #(parameter P = 2, parameter int Q = 1) (input logic s, output logic [3:0] y0, output logic [3:0] y1, output logic [7:0] w);
  logic [3:0] t;
  leaf #(.W(4)) u0 ({2'b10 << 1, 2'b01}, {3'b001 << Q, 3'b110}, y0);
  leaf #(.W(4)) u1 ({{2{1'b1 << P}}, 2'b1x}, {{2'b01, 1'b1 << 3}, 3'o5}, y1);
  assign t = {1'b1 << P, 3'b010};
  assign w = {2{2'b01 << 1, {1'b1, 1'b0 << 2}}};
  wire [4:0] n = {s, 4'b0011 << 2};
  always_comb begin
    if (s) $display("%b", {1'b1 << 2, 1'b0});
  end
endmodule
module y01 (input logic s, output logic [3:0] a0, a1, b0, b1, output logic [7:0] w0, w1);
  mid #(.P(8)) m0 (s, a0, a1, w0);
  mid #(.P(0), .Q(2)) m1 (s, b0, b1, w1);
endmodule
