module top(input int x, output logic z);
  assign z = x matches 8'd5 ? 0 : 1;
endmodule
