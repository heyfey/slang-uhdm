module top(input logic [7:0] a, output logic signed [31:0] q);
  parameter logic [7:0] arr = 8'h5;
  assign q = $high(arr);
endmodule
