typedef struct packed {
  logic [1:0] hdr;
  logic [2:0] pay;
} pkt_s;
module dut #(parameter type PT = pkt_s) (output logic [2:0] y);
  typedef struct packed { PT f; logic g; } w_t;
  w_t w;
  PT s;
  assign w = '0;
  assign s = '0;
  assign y = s.pay ^ w.f.pay;
endmodule
