// parameter override child twice
module child #(parameter int W = 2)(input logic [W-1:0] a, output logic [W-1:0] y);
  assign y = ~a;
endmodule
module top(input logic [3:0] a, output logic [3:0] y, output logic [1:0] z);
  child #(.W(4)) u0(.a(a), .y(y));
  child u1(.a(a[1:0]), .y(z));
endmodule
