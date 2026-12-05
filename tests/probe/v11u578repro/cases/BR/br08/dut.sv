module sub (input logic [1:0] a, output logic [1:0] y);
  assign y = a;
endmodule
module dut (input logic [2:0] x, output logic [1:0] y);
  localparam [7:0] p = 8'h5;
  sub u (.a(p[x +: 2]), .y);
endmodule
