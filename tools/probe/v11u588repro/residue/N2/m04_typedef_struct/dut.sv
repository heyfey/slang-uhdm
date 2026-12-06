module top;
typedef struct {int a;} i;
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endmodule
