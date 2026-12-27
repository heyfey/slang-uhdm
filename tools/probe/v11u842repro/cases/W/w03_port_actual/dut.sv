module sub(input logic [7:0] i, output logic [7:0] o);
  assign o = i;
endmodule
module top(input logic b, output logic [7:0] o);
  localparam logic [7:0] A = 8'hA0;
  sub s(.i($unsigned(A + b)), .o(o));
endmodule
