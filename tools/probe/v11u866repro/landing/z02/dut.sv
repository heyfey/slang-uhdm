module top(input logic [7:0] a, input logic [7:0] b, output logic y);
  ghost u(.p(a[3]), .q({a[1:0], b[7:6]}), .r(a + b), .y(y));
endmodule
