module sub #(parameter int W = 6) (input logic [31:0] a, output logic [W-1:0] y);
  localparam type T = logic [W-1:0];
  assign y = T'(a);
endmodule
module dut(input logic [31:0] a, output logic [5:0] y0, output logic [2:0] y1);
  sub u0(.a(a), .y(y0));
  sub #(.W(3)) u1(.a(a), .y(y1));
endmodule
