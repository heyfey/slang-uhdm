module c(input logic [3:0] a, output logic y); assign y = ^a; endmodule
module top #(parameter int N = 4)(input logic [7:0] a, output logic y);
  if (1) begin : g
    c u(.a((N)'(a)), .y(y));
  end
endmodule
