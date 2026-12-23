package q;
  function int h(int a);
    int arr [0:3];
    int s [0:1];
    arr[0] = a;
    s = arr[0:1];
    h = s[0];
  endfunction
endpackage
package r;
  import q::*;
endpackage
module top;

endmodule
