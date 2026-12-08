module c #(parameter B = 1);
    logic [7:0] o;
  assign o = B;
endmodule
module top;
  localparam P3 = 3;
  localparam P5 = 5;
  localparam P6 = 6;
  c #(.B('d3)) u1();
  c #(.B('d5)) u2();
  c #(.B('d6)) u3();
endmodule
