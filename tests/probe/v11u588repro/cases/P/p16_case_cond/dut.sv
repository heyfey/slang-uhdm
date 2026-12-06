module top;
int arr[4];
int s;
initial foreach (arr[i]) case (i) 1: s = 1; default: s = 2; endcase
endmodule
