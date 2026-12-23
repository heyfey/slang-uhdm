module top(input a);
covergroup cg; coverpoint a; endgroup
cg arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endmodule
