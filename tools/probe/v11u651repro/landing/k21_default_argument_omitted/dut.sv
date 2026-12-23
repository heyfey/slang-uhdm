module top(output logic [31:0] o);
  function automatic int g(int a, int b = 3);
    return a + b;
  endfunction
  localparam int P = g(1);
  localparam logic [7:0] Q = g(2);
  logic [31:0] x;
  assign x = Q;
  assign o = P;
endmodule
