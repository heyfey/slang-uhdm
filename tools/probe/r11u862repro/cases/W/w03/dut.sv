module sub(input logic a, input logic b, output logic c);
endmodule
module top;
logic a, b, c, x;
sub u(.b(x), .*);
endmodule
