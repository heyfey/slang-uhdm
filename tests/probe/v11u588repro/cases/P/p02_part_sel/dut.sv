module top;
int arr[4];
int s;
logic [7:0] v;
logic [1:0] x;
initial foreach (arr[i]) x = v[i +: 2];
endmodule
