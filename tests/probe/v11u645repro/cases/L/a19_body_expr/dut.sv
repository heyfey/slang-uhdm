module top(input logic [3:0] b, output logic [3:0] o);
  let A = b + 1;
  assign o = A;
endmodule
