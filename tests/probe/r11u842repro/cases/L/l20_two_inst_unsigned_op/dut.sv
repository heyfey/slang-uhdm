module sub(input logic b, output logic [7:0] o);
  localparam logic [7:0] A = 8'hA0;
  assign o = $unsigned(A + b);
endmodule

module top(input logic b, output logic [7:0] o1, output logic [7:0] o2);
  sub u1(.b(b), .o(o1));
  sub u2(.b(b), .o(o2));
endmodule
