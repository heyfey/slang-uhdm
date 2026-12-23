localparam A = 4;
localparam B = 2;
localparam [A:0] M1 = 5'd9;
localparam [A:B] M2 = 3'd5;
localparam logic [A-1:0] M3 = 4'ha;
localparam bit [B:0] M4 = 3'd6;
module rd #(parameter X = M1) (output logic [A:0] o);
  localparam Y = M2;
  localparam Z = M3;
  assign o = X + Y + Z;
endmodule
module top(output logic [4:0] o1, output logic [4:0] o2, output logic [2:0] o3);
  parameter D = M1;
  localparam F = M4;
  rd r0(.o(o1));
  rd #(.X(5'd1)) r1(.o(o2));
  assign o3 = F;
endmodule
