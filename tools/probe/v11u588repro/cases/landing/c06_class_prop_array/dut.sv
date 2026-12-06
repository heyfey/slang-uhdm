class C;
  int arr[3];
endclass
module top;
C o;
int s;
initial begin
  o = new;
  foreach (o.arr[i]) s = s + i;
end
endmodule
