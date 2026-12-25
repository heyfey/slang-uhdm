module top(input logic [5:2] arr, output logic [31:0] q);
  assign q = $left(arr);
endmodule
