module top(output logic [39:0] o1, output logic [39:0] o2, output logic [39:0] o3, output logic [39:0] o4);
  parameter logic [39:0] P = 'h80000000;
  localparam logic [39:0] Q = 'sh80000000;
  localparam R = 'h80000000;
  localparam logic signed [39:0] S = 'shFFFFFFFF;
  assign o1 = P;
  assign o2 = Q;
  assign o3 = R;
  assign o4 = S;
endmodule
