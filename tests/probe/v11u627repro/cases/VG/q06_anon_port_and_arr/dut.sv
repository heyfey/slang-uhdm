module dut #(parameter type PT = struct packed { logic [1:0] hdr; logic [2:0] pay; }) (input PT si, output logic [2:0] y);
  PT [1:0] arr;
  assign arr = {si, si};
  assign y = arr[1].pay;
endmodule
