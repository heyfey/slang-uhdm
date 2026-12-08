typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
module dut #(parameter type PT = pkt_s) (output logic [2:0] y);
  PT [1:0] arr;
  PT s;
  assign arr = '0;
  assign s = arr[0];
  assign y = s.pay;
endmodule
