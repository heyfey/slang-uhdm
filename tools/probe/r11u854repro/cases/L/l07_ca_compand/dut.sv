module top(input int x, input logic y, output logic z);
  assign z = x matches 5 &&& y ? 0 : 1;
endmodule
