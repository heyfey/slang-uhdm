typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module dut (input pkt_s s, output logic o);
  always_comb begin
    case (s)
      pkt_s'{hdr: 3'd1, default: '0}: o = 1'b1;
      default: o = 1'b0;
    endcase
  end
endmodule
