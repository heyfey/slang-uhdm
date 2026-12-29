module top;
  int i; logic c; int a[2];
  initial begin : B
    if (c) begin : L if (c) disable L; end
  end
endmodule
