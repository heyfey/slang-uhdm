module c #(parameter B = 1);
    logic [7:0] o;
  assign o = B;
endmodule
module top;
  localparam P3 = 3;
  localparam P5 = 5;
  localparam P6 = 6;
  for (genvar i = 0; i < 2; i++) begin : g
    c #(.B('d3)) u();
  end
endmodule
