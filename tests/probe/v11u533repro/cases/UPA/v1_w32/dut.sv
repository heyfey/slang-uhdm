module top(output wire [31:0] o);
  localparam R = 'h80000000;
  assign o = R;
endmodule
