module top;
  int i; logic c; int a[2];
  initial fork : B
    case (i) 0: disable B; endcase
  join
endmodule
