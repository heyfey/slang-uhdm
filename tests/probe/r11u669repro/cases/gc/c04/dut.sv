// chain of three levels
module leaf(input logic [3:0] a, output logic [3:0] y);
  assign y = a + 4'd1;
endmodule
module mid(input logic [3:0] a, output logic [3:0] y);
  leaf l(.a(a), .y(y));
endmodule
module top(input logic [3:0] a, output logic [3:0] y);
  mid m(.a(a), .y(y));
endmodule
