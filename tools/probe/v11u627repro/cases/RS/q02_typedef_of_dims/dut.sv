typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
module dut #(parameter type PT = pkt_s) (output logic [2:0] y);
  typedef PT [1:0] arr_t;
  arr_t a2;
  PT [1:0] arr;
  assign a2 = '0;
  assign arr = a2;
  assign y = arr[1].pay;
endmodule
