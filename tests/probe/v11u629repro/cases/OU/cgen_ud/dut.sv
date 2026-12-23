module c #(parameter B = 1);
    if (1) begin : cg
    logic x;
  end
  logic [7:0] o;
  assign o = B;
endmodule
module top;
  localparam P3 = 3;
  localparam P5 = 5;
  localparam P6 = 6;
  c #(.B('d3)) u1();
endmodule
