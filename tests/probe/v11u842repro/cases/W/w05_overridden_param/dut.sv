module sub #(parameter logic [7:0] A = 8'hA0) (input logic b, output logic [7:0] o);
  assign o = $unsigned(A + b);
endmodule
module top(input logic b, output logic [7:0] o);
  sub #(.A(8'h11)) s(.b(b), .o(o));
endmodule
