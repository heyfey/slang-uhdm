module top #(parameter N = 4) (input logic [7:0] a, output logic [7:0] y);
  localparam bit signed [1:-1] P = 3'sb101;
  function automatic logic [7:0] f(input logic [7:0] x);
    logic [7:0] m [N-1:0];
    for (int i = 0; i < N; i++) m[i] = x + i;
    return m[N-1];
  endfunction
  assign y = f(a) + P;
endmodule
