module top(input logic [3:0] b, output logic [3:0] o, output logic [3:0] y);
  localparam P = 2;
  let A = 1;
  assign o[P] = A;
endmodule
