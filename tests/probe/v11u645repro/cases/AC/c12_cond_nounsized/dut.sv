module top(input logic [3:0] b, output logic [3:0] o);
  localparam P = 2;
  let A = 1;
  assign o = b[0] ? A : P;
endmodule
