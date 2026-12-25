logic [9:4] arr;
module top(output logic [31:0] q);
  assign q = $left(arr);
endmodule
