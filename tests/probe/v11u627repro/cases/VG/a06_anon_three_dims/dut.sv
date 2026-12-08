module dut #(parameter type PT = struct packed { logic [1:0] hdr; logic [2:0] pay; }) (output logic [2:0] y);
  PT [1:0][1:0][0:0] arr;
  assign arr = '1;
  assign y = arr[1][0][0].pay;
endmodule
