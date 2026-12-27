module leaf #(parameter P = 0, parameter Q = 4'd1, parameter R = "ab", parameter S = {2{2'b10}}) (output logic [15:0] y);
  assign y = 16'(P) + 16'(Q) + 16'(S);
endmodule
module mid #(parameter A = 1, parameter B = 8'h10) (output logic [15:0] y0, y1);
  leaf #(.P(A), .Q(B)) l0 (.y(y0));
  leaf #(.P(4'b1010), .Q(B + 1)) l1 (.y(y1));
endmodule
module top (output logic [15:0] y [14]);
  leaf #(.P(4'b0110))            u0  (.y(y[0]));
  leaf #(.P(8'hA5))              u1  (.y(y[1]));
  leaf #(.P(6'o17))              u2  (.y(y[2]));
  leaf #(.P(5'd9))               u3  (.y(y[3]));
  leaf #(.P(4'sd3))              u4  (.y(y[4]));
  leaf #(.P(-4'sd3))             u5  (.y(y[5]));
  leaf #(.P(12'h0_f_f))          u6  (.y(y[6]));
  leaf #(.P(4'b1x0z))            u7  (.y(y[7]));
  leaf #(.P('h3c))               u8  (.y(y[8]));
  leaf #(.P(17), .Q(3'b101))     u9  (.y(y[9]));
  leaf #(4'hc, 2'b11)            u10 (.y(y[10]));
  leaf #(.R("xyz"), .S(8'h3c))   u11 (.y(y[11]));
  mid  #(.A(3'b011), .B(8'h20))  u12 (.y0(y[12]), .y1(y[13]));
  for (genvar i = 0; i < 2; i++) begin : g
    logic [15:0] t;
    leaf #(.P(4'hf), .Q(i)) v (.y(t));
  end
  leaf u13 (.y());
  defparam u13.P = 6'b101010;
endmodule
