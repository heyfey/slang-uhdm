module dut #(parameter type PT = enum logic [1:0] {E0, E1, E2}) (output logic [1:0] y);
  PT [1:0] arr;
  assign arr = '0;
  assign y = arr[1];
endmodule
