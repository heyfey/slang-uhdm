module sub(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule

module top(input logic [7:0] x, output logic [7:0] y);
  function automatic int f(int v); return v * 2; endfunction
  localparam F = f(3);
  sub u(.a(F + 1), .y(y));
endmodule
