module top;
  int k;
  initial begin
    int a[$][2];
    foreach (a[i, j]) k++;
  end
endmodule
