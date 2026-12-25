module top(output logic [64:0] q);
  logic [9:4] arr;
  assign q = $left(arr);
endmodule
