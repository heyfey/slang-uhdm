module sub #(parameter N = 4) (input logic [7:0] a, output logic [7:0] y);
  localparam logic [-N:-1] P = '1;
  function automatic logic [7:0] f(input logic [7:0] x);
    logic [7:0] m [0:N-1];
    for (int i = 0; i < N; i++) m[i] = x + i;
    return m[0];
  endfunction
  assign y = f(a) ^ P;
endmodule
module top(input logic [7:0] a, output logic [7:0] y, z);
  sub #(.N(2)) u1(.a(a), .y(y));
  sub #(.N(8)) u2(.a(a), .y(z));
endmodule
