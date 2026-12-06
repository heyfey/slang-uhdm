module top (output logic [31:0] q);
  localparam bit [39:0] P = 40'd300;
  wire [7:0] n = P;
  assign q = n;
endmodule
