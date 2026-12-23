module top(output logic signed [39:0] o);
  localparam R = 'h80000000;
  assign o = R;
endmodule
