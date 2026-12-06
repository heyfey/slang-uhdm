module top;
int arr[4];
int s;
initial foreach (arr[i]) if (i inside {1, 2}) s = 1;
endmodule
