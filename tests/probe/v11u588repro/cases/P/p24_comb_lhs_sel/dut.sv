module top;
logic [3:0] x;
logic arr[4];
always_comb foreach (arr[i]) x[i] = arr[i];
endmodule
