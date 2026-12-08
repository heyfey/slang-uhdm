module dut #(parameter type PT = struct packed { logic [1:0] hdr; logic [2:0] pay; }) (output logic [2:0] y);
  var PT [1:0] arr;
  assign arr = '0;
  assign y = arr[1].pay;
endmodule
