typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
module dut #(parameter type PT = pkt_s) (input PT si, output logic [2:0] y);
  PT [1:0] arr;
  assign arr = {si, si};
  assign y = arr[1].pay;
endmodule
