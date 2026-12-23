task automatic g(output logic [3:0] o, input logic [3:0] i);
  o = i;
endtask
task automatic t(output logic [3:0] r, input logic [3:0] a, input logic c);
  logic [3:0] u;
  logic [3:0] arr [2];
  int n;
  begin
    g(u, a);
  end
  if (c) g(u, a); else g(u, ~a);
  n = 2;
  while (n > 0) begin
    g(u, a);
    n--;
  end
  repeat (2) g(u, a);
  do g(u, a); while (0);
  foreach (arr[k]) g(arr[k], a);
  r = u;
endtask
module top(input logic [3:0] a, input logic c, output logic [3:0] r);
  always_comb t(r, a, c);
endmodule
