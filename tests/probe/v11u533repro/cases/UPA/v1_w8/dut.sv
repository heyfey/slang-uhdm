module top(output wire [7:0] o);
  localparam R = 'h80000000;
  assign o = R;
endmodule
