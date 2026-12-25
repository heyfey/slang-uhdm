module top(output logic [7:0] q);
  logic [9:4] arr;
  assign q[3:0] = $left(arr);
endmodule
