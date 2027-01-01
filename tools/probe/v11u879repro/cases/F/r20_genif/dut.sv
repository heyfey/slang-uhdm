module top;
  parameter real P = 2.0;
  if (1) begin : g
    localparam U = P;
    localparam real R = P;
    localparam [63:0] W = P;
  end
endmodule
