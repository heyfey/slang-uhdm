module m(output logic [31:0] o);
  function automatic int f(int a);
    int arr [2]; arr[0] = 6; arr[0] += 2; return arr[0];
  endfunction
  assign o = f(3);
endmodule
