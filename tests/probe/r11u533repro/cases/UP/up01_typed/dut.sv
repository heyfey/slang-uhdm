module top(output logic [39:0] o1, output logic [39:0] o2, output logic [39:0] o3, output logic [39:0] o4);
  parameter logic [39:0] P = 'h5;
  localparam logic [39:0] Q = 'o17;
  localparam logic [39:0] R = 'b1010;
  localparam logic [39:0] S = 'd7;
  assign o1 = P;
  assign o2 = Q;
  assign o3 = R;
  assign o4 = S;
endmodule
