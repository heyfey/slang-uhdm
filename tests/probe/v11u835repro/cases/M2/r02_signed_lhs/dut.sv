module top(output logic signed [7:0] q);
  logic [9:4] arr;
  assign q = $left(arr);
endmodule
