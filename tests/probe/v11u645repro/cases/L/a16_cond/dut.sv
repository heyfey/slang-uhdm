module top(input logic [3:0] b, output logic [3:0] o);
  let A = 1;
  assign o = b[0] ? A : 2;
endmodule
