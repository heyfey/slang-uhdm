`define A
module m (input [3:0] a, output [3:0] b, output [3:0] c);
  if (1) begin : g `ifdef A assign b = a; `endif end
    assign c = a;
endmodule
