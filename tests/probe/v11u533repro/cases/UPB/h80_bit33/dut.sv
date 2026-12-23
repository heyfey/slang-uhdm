module top(output bit [32:0] o);
  localparam R = 'h80000000;
  assign o = R;
endmodule
