module top(output logic [39:0] o1, output logic [39:0] o2);
  localparam R = 'h80000000;
  localparam [39:0] T = 'h80000000;
  assign o1 = R;
  assign o2 = T;
endmodule
