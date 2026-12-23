// foreach over a local array refines a local the return reads
module dut (output [31:0] y);
  function int f(input int d);
    int t;
    int arr [4];
    t = 0;
    foreach (arr[i]) t = t + i;
    return t;
  endfunction
  assign y = f(1);
endmodule
