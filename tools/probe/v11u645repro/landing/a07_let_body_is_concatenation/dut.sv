module top(input logic [1:0] d, input logic [1:0] e, output logic [3:0] o);
  let A = {d, e};
  assign o = A;
endmodule
