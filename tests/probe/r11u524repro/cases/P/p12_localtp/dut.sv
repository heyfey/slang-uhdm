module inner #(parameter int N = 2) (input logic [N-1:0] d, output logic [N-1:0] q);
  localparam type T = logic [N-1:0];
  T r;
  assign r = d;
  assign q = r;
endmodule
module dut(input logic [3:0] d, output logic [3:0] q);
  inner #(4) i1 (.d(d), .q(q));
endmodule
