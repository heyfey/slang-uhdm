module a19_big #(parameter int N = 1024, parameter int M = 65536) ();
  logic [7:0] a [N];
  logic       b [M];
  logic [7:0] c [N][N];
endmodule
