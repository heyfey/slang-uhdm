module top;
logic [3:0] arr[4];
initial foreach (arr[i]) arr[i][i] = 1'b1;
endmodule
