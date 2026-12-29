module top;
  int i; logic c; int a[2];
  initial begin : B
    case (i) 0: begin : L if (c) disable L; end endcase
  end
endmodule
