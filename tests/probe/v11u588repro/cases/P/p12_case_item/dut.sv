module top;
int arr[4];
int s;
initial foreach (arr[i]) case (s) i: s = 1; default: s = 2; endcase
endmodule
