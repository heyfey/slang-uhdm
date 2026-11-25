module top(output wire [39:0] o1);
  localparam R = 'h80000000;
  generate if (R > 0) begin : g
    wire [39:0] w;
    assign w = R;
  end endgenerate
  assign o1 = R;
endmodule
