module top(input int x, output logic z);
  assign z = x matches 5 ? 0 : 1;
endmodule
