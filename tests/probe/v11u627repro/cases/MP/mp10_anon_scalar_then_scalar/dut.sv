module dut #(parameter type PT = struct packed { logic [1:0] hdr; logic [2:0] pay; }) (output logic [2:0] y);
  PT s;
  PT arr;
  assign arr = '0;
  assign s = arr;
  assign y = s.pay;
endmodule
