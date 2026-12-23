module top(output logic [31:0] o);
  function automatic int f(int a);
    return a + 3;
  endfunction
  localparam integer A = f(1);
  localparam byte B = f(2);
  localparam longint C = f(3);
  logic [31:0] x, y;
  assign x = A;
  assign y = B;
  assign o = C;
endmodule
