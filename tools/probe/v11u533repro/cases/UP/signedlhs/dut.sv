module top(output wire signed [39:0] o1, output int o2, output logic [39:0] o3);
  localparam R = 'h80000000;
  localparam S = 'o777;
  assign o1 = R;
  assign o2 = S;
  assign o3 = R;
endmodule
