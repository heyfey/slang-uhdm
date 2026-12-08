typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
module dut #(parameter type PT = pkt_s) (output logic [2:0] y);
  PT s;
  var PT [1:0] arr;
  assign s = '0;
  assign arr = '0;
  assign y = arr[1].pay ^ s.pay;
endmodule
