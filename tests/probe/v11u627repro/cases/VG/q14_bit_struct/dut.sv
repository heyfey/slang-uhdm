typedef struct packed { bit [1:0] hdr; bit [2:0] pay; } pkt_s;
module dut #(parameter type PT = pkt_s) (output logic [2:0] y);
  PT [1:0] arr;
  assign arr = '0;
  assign y = arr[1].pay;
endmodule
