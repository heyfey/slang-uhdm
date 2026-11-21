module top(output logic o);
  parameter int P = 4'b1010;
  logic [P:0] w;
  assign w = '0;
  assign o = w[0];
endmodule
