module top;
  int i; logic c; int a[2];
  initial begin : B
    for (int k = 0; k < 2; k++) begin : L if (c) disable L; end
  end
endmodule
