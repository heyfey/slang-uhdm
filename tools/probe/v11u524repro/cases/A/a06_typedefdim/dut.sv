typedef logic [3:0] nib_t;
module inner #(parameter type T = logic) (input T d, output T q);
  assign q = d;
endmodule
module dut(input logic [7:0] d, output logic [7:0] q);
  inner #(nib_t [1:0]) u_in (.d(d), .q(q));
endmodule
