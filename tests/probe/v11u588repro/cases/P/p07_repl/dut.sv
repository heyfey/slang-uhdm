module top;
int arr[4];
int s;
logic [63:0] x;
initial foreach (arr[i]) x = {2{i}};
endmodule
