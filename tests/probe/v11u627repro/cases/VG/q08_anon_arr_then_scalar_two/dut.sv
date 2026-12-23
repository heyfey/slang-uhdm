module dut #(parameter type PT = struct packed { logic [1:0] hdr; logic [2:0] pay; }) (output logic [2:0] y);
  PT [1:0] arr;
  PT s1;
  PT s2;
  assign arr = '0;
  assign s1 = arr[0];
  assign s2 = s1;
  assign y = s2.pay;
endmodule
