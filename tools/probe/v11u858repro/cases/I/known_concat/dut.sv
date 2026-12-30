module bar(output logic [1:0] y); assign y = 2'b0; endmodule
module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  bar k(.y({n1, n2}));
endmodule
