module top(input int x, output logic z);
  localparam int P = 5;
  assign z = x matches P ? 0 : 1;
endmodule
