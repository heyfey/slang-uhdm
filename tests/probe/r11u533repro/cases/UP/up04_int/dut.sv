module top(output int o1, output logic [7:0] o2, output logic [15:0] o3);
  parameter int P = 'h8000_0000;
  parameter logic [7:0] Q = 'h3;
  parameter bit [15:0] R = 'hFF;
  assign o1 = P;
  assign o2 = Q;
  assign o3 = R;
endmodule
