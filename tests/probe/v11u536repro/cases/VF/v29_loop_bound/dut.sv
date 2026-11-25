module top(input logic clk, input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] rev(logic [7:0] x);
    localparam int N = 8;
    logic [7:0] r;
    for (int i = 0; i < N; i++) r[i] = x[N-1-i];
    return r;
  endfunction
  always_ff @(posedge clk) y <= rev(a);
endmodule
