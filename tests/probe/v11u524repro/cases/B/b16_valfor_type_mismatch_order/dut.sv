module inner #(parameter int A = 1, parameter type T = logic, parameter int B = 2) (input T d, output T q, output logic [A+B-1:0] w);
  assign q = d;
  assign w = '0;
endmodule
module dut(input logic [6:0] d, output logic [6:0] q, output logic [4:0] w);
  inner #(2, logic [6:0], 3) u_in (.d(d), .q(q), .w(w));
endmodule
