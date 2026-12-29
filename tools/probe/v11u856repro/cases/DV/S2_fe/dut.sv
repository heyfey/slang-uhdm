module top;
  int i; logic c; int a[2];
  initial begin : B
    foreach (a[k]) begin : L if (c) disable L; end
  end
endmodule
