interface ifc(input logic b);
  localparam logic [7:0] A = 8'hA0;
  logic [7:0] o;
  assign o = $unsigned(A + b);
endinterface
module top(input logic b, output logic [7:0] o);
  ifc i(b);
  assign o = i.o;
endmodule
