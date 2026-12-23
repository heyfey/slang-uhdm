function automatic void sink(int v); endfunction
function automatic void f(int a, int b);
  sink(a);
  if (a > 0) sink(a);
  begin
    sink(b);
  end
  if (b > 0) begin
    sink(b);
  end
  for (int i = 0; i < 2; i++) sink(a);
endfunction
module top; endmodule
