module dut(input logic a, output logic [63:0] o);
  generate if (1) begin : g
    struct packed { logic [7:0] x; logic [7:0] y; } lv;
    assign lv = 1'b1 ? (32'd2 && 32'd3) : 32'd0;
    assign o = lv;
  end endgenerate
endmodule
