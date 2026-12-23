module top(input logic b, output logic [3:0] o);
  let A = 1;
  assign o[A()] = b;
endmodule
