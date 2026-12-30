module top #(parameter SEL = 1, parameter [7:0] A = 8'h12, parameter B = 3)
            (input [7:0] b, output [7:0] y, output [7:0] z, output [7:0] w, output [31:0] v);
  assign y = SEL ? A : b;
  assign z = SEL ? b : A;
  assign w = (SEL == 0) ? b : A;
  assign v = SEL ? B : 32'd0;
endmodule
