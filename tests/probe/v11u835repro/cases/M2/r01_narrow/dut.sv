module top(output logic [2:0] q);
  logic [9:4] arr;
  assign q = $left(arr);
endmodule
