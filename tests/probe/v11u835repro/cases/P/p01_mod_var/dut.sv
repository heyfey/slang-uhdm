module top(output logic [31:0] q);
  logic [9:4] arr;
  assign q = $left(arr);
endmodule
