module inner #(parameter type T = logic, localparam int L = 2, parameter int W = 3) (input T d, output T q, output logic [W-1:0] w);
  assign q = d;
  assign w = '0;
endmodule
module dut(input logic [5:0] d, output logic [5:0] q, output logic [3:0] w);
  inner #(logic [5:0], 4) u_in (.d(d), .q(q), .w(w));
endmodule
