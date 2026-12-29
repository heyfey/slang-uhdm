module top(input int x, output logic z);
  initial z = x matches 5 ? 0 : 1;
endmodule
