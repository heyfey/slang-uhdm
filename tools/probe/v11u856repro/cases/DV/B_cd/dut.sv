module top;
  int i; logic c; int a[2];
  initial begin : B
    case (i) default: disable B; endcase
  end
endmodule
