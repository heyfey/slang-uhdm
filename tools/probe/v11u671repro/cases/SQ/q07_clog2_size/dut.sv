module top (input logic [7:0] a, input bit [3:0][1:0] pp, output logic [7:0] o);
  bit [3:0][1:0] bm;
  logic [3:0][1:0] lm;
  bit [7:0] b1;
  logic [7:0] l1;
  assign bm = a; assign lm = a; assign b1 = a; assign l1 = a;
  if (1) begin : g
    wire [7:0] gl;
    assign gl = a;
    wire [7:0] w = $clog2($size(bm));
    assign o = w;
  end
endmodule
