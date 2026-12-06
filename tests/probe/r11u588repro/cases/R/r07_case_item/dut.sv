module top;
int arr[4];
int s;
initial foreach (arr[i]) case (i) 0: s = 1; default: s = 2; endcase
endmodule
