module top;
  parameter real P = 2.0;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam U = P;
    localparam real R = P;
    localparam [63:0] W = P;
  end
endmodule
