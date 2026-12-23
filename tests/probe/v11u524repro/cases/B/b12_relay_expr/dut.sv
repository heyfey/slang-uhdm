module leaf #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module mid #(parameter type T = logic) (input T d, output T q);
  leaf #(logic [$bits(T)-1:0]) u_leaf (.d(d), .q(q));
endmodule
module dut(input logic [7:0] d, output logic [7:0] q);
  mid #(logic [7:0]) u_mid (.d(d), .q(q));
endmodule
