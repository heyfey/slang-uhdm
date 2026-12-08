typedef struct packed { int n; logic [2:0] pay; } pkt_s;
module dut #(parameter type PT = pkt_s) (output logic [2:0] y);
  PT s;
  PT [1:0] arr;
  assign s = '0;
  assign arr = '1;
  assign y = arr[1].pay ^ s.pay;
endmodule
