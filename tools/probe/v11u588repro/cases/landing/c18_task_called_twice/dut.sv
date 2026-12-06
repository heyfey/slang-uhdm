module top;
int a[4];
int s;
task automatic t(input int base);
  foreach (a[i]) s = base + i;
endtask
initial begin
  t(1);
  t(2);
end
endmodule
