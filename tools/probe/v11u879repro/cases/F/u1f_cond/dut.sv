module top;
  parameter P = 'h1f;
  localparam U = (1 ? P : 0);
  localparam real R = (1 ? P : 0);
  localparam [63:0] W = (1 ? P : 0);
endmodule
