module sink(input logic [7:0] d, output logic [7:0] q);
  assign q = d;
endmodule
module top(output logic [7:0] q);
  logic [9:4] arr;
  sink u(.d($left(arr)), .q(q));
endmodule
