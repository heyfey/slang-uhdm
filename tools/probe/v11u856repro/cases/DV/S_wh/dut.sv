module top;
  int i; logic c; int a[2];
  initial begin : B
    while (c) begin : L disable L; end
  end
endmodule
