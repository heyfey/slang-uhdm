module inner #(type T = logic [3:0]) (input logic [3:0] d, output logic [3:0] q);
  T r;
  assign r = d;
  assign q = r;
endmodule
module dut(input logic [3:0] d, output logic [3:0] q);
  inner #(logic [3:0]) u_in (.d(d), .q(q));
endmodule
