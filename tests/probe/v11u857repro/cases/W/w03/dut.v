module top(input a, output logic [3:0] z);
  assign z = {4{a}};
endmodule
