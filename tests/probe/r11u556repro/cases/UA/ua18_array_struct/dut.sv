// unpacked array and struct $unit variables
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t s;
int arr [4];
module top;
  initial begin s.a = 1; arr[0] = 2; $display(s, arr[0]); end
endmodule
