module top(output logic z);
  int x = 5;
  assign z = x matches 5 ? 0 : 1;
endmodule
