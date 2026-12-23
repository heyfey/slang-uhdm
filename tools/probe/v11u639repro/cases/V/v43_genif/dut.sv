typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module dut #(parameter bit E = 1) (output pkt_s o);
  if (E) begin : g
    assign o = pkt_s'{hdr: 3'd2, default: '0};
  end else begin : h
    assign o = '0;
  end
endmodule
