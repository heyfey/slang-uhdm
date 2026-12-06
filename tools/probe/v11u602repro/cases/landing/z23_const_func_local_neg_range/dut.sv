module top(input logic [7:0] a, output logic [7:0] y);
  function automatic int f(input int n);
    int arr [1:-1];
    arr[1] = n; arr[0] = n + 1; arr[-1] = n + 2;
    return arr[1] + arr[0] + arr[-1];
  endfunction
  localparam int K = f(1);
  localparam logic [K-1:-1] P = '0;
  assign y = a + K + P;
endmodule
