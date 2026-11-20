module a05_gen_localparam #(parameter int N = 2) ();
  for (genvar i = 0; i < N; i++) begin : g
    localparam int GL = i + 2;
    logic [3:0] a [GL];
    wire  [3:0] w [GL];
  end
  if (N > 1) begin : c
    localparam int CL = N * 3;
    logic [3:0] b [CL];
  end
endmodule
