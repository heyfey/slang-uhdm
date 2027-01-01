module top;
  parameter real P = 2.0;
  localparam U = (1 ? P : 0);
  localparam real R = (1 ? P : 0);
  localparam [63:0] W = (1 ? P : 0);
endmodule
