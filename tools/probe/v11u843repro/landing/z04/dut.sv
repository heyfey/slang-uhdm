module y04 #(parameter A = ~4'b1010,
             parameter B = &8'hFF,
             parameter logic [3:0] T = ~4'b0101,
             parameter int I = ~8'd5) (output logic [15:0] o);
  localparam C = |4'b0000;
  localparam D = ^6'b101010;
  localparam E = !4'd3;
  localparam F = -4'sd3;
  localparam G = +4'd3;
  localparam H = ~(~4'b1100);
  localparam J = ~&4'b1111;
  localparam K = ~{2'b10, 2'b01};
  localparam L = ~A;
  localparam M = ~(4'b1010 & 4'b0110);
  localparam N = !(~4'b1111);
  localparam O = ~4'b1x0z;
  localparam [7:0] PP = ~4'b1010;
  localparam Q = ~'d5;
  localparam R = (~4'b1010);
  localparam S = ~4'b1010 + 4'd1;
  if (~1'b0) begin : g
    localparam U = ~3'b010;
    assign o[2:0] = U;
  end
  assign o[15:3] = {A, B, C, D, E};
  leaf #(.X(~2'b01)) u ();
endmodule
module leaf #(parameter X = ~3'b000, parameter Y = &2'b11) ();
endmodule
