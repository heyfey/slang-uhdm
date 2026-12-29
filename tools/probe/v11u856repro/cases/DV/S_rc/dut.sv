module top;
  int i; logic c; int a[2];
  initial begin : B
    randcase 1: begin : L disable L; end endcase
  end
endmodule
