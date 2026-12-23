module top;
int arr[4];
int s;
for (genvar g = 0; g < 2; g++) begin : G
  initial foreach (arr[i]) s = s + i;
end
endmodule
