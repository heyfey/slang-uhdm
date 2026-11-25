module top(output logic [39:0] o1, output logic [39:0] o2, output logic [39:0] o3);
  parameter logic [39:0] P = 'b1z;
  localparam logic [39:0] Q = 'b10z;
  localparam logic [39:0] R = 'bz1;
  assign o1 = P;
  assign o2 = Q;
  assign o3 = R;
endmodule
