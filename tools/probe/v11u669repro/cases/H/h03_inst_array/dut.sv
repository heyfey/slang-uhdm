module cell (input logic [1:0] a, output logic [1:0] y);
  assign y = ~a;
endmodule
module dut (input logic [7:0] a, output logic [7:0] y);
  cell ca [3:0] (.a(a), .y(y));
endmodule
