module inner #(parameter int W = 4, parameter type T = logic [W-1:0]) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic [15:0] d, output logic [15:0] q);
  inner #(8, logic [15:0]) u_in (.d(d), .q(q));
endmodule
