module top(input logic [20:0] a, output logic [3:0] q);
  logic [20:0] arr;
  assign arr = a;
  assign q = $high(arr);
endmodule
