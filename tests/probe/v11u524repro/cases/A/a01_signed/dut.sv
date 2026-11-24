module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic signed [7:0] d, output logic signed [7:0] q);
  inner #(logic signed [7:0]) u_in (.d(d), .q(q));
endmodule
