module top;
int a[4];
int r[$];
initial foreach (a[i]) r = a.find with (item == i);
endmodule
