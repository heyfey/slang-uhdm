module top(output wire [63:0] o);
  localparam R = 'h80000000;
  assign o = R;
endmodule
