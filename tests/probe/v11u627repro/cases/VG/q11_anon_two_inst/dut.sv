module leaf #(parameter type PT = struct packed { logic [1:0] hdr; logic [2:0] pay; }) (output logic [2:0] y);
  PT [1:0] arr;
  PT s;
  assign arr = '0;
  assign s = arr[1];
  assign y = s.pay;
endmodule
module dut (output logic [2:0] y1, output logic [2:0] y2);
  leaf a (.y(y1));
  leaf b (.y(y2));
endmodule
