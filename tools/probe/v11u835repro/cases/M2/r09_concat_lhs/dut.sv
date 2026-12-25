module top(output logic [3:0] q, output logic [3:0] p);
  logic [9:4] arr;
  assign {q, p} = $left(arr);
endmodule
