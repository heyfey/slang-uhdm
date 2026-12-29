module top;
  int i; logic c; int a[2];
  initial begin : B
    #1 begin : L if (c) disable L; end
  end
endmodule
