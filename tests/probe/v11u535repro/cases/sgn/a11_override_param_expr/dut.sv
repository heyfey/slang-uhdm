module sub #(parameter signed K = -2) (input logic signed [7:0] a, output logic signed [39:0] y);
  assign y = a + K;
endmodule
module dut #(parameter int P = -3) (input logic signed [7:0] a, output logic signed [39:0] y0, y1, y2);
  localparam signed Q = P - 1;
  sub #(.K(P*2)) u0(.a(a), .y(y0));
  sub #(.K(P)) u1(.a(a), .y(y1));
  sub #(.K(Q)) u2(.a(a), .y(y2));
endmodule
