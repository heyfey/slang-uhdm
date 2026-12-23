parameter int unsigned WR = 26;
module top; if (WR == 0) begin : ro logic x; end else if (WR == V) begin : rw logic y; end else begin : rorw logic z; end endmodule
