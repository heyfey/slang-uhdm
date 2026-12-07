module leaf (input logic [3:0] a, output logic [3:0] r); assign r = ~a; endmodule
module mid #(parameter int N = 2) (input logic [3:0] x, output logic [3:0] y);
  leaf l [N] (.a(x), .r());
  assign y = ~l[N-1].r;
endmodule
module dut;
  mid u ();
  mid w ();
endmodule
