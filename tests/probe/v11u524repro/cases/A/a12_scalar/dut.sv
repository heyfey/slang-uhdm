module inner #(parameter type T = logic [3:0]) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic d, output logic q);
  inner #(logic) u_in (.d(d), .q(q));
endmodule
