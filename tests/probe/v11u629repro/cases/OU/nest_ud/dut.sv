module c #(parameter B = 1);
    logic [7:0] o;
  assign o = B;
endmodule
module mid #(parameter B = 1);
  c #(.B(B)) u();
endmodule
module top;
  localparam P3 = 3;
  localparam P5 = 5;
  localparam P6 = 6;
  mid #(.B('d3)) m1();
  mid #(.B('d5)) m2();
endmodule
