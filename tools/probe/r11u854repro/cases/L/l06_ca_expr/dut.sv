module top(input int x, output logic z);
  assign z = x matches (2 + 3) ? 0 : 1;
endmodule
