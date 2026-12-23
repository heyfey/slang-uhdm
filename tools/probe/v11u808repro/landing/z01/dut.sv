module sub #(parameter int W = 4,
             parameter A = 2'b11 + 2'b01,
             parameter B = 2'b10 + 2'b01,
             parameter logic [3:0] E = 2'b11 + 2'b11)
            (output logic [7:0] o);
  localparam C = 3'o7 * 3'o2;
  localparam D = 2'b01 - 2'b10;
  localparam F = A + 1;
  localparam G = (2'b10 + 2'b01) + 2'b01;
  localparam H = 4'hF + 4'h1;
  localparam I = 2'b11 + 2'd1;
  wire [3:0] w = 2'b11 + 2'b01;
  assign o = A + B + C + D + E + F + G + H + I + W + w;
endmodule
module y01(output logic [7:0] a, b);
  sub u0(a);
  sub #(.W(2), .A(3'b111 + 3'b001)) u1(b);
endmodule
