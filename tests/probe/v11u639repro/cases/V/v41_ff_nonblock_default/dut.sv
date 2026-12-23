typedef struct packed { logic [2:0] hdr; logic [4:0] len; logic ok; } pkt_s;
module dut (input logic clk, rst, input logic [4:0] d, output pkt_s q);
  always_ff @(posedge clk) begin
    if (rst) q <= pkt_s'{default: '0};
    else q <= pkt_s'{len: d, ok: 1'b1, default: '0};
  end
endmodule
