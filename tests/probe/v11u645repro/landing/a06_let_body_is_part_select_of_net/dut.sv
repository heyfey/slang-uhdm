module top(input logic [7:0] d, output logic [3:0] o);
  let A = d[3:0];
  assign o = A;
endmodule
