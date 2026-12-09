package pk;
  parameter int A = 3;
  parameter int B = 5;
  localparam int L = 7;
  function automatic int f(input int x); return x + 1; endfunction
endpackage
module top(input logic [7:0] a, output logic [7:0] o);
  logic [(pk::A ? 3 : 1):0] v;
  assign v = a[3:0];
  assign o = v;
endmodule
