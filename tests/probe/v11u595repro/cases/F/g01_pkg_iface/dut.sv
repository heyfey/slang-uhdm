package fp;
  interface class arr;
  endclass
endpackage
import fp::*;
module top;
  int arr[4];
  int n;
  initial foreach (arr[k]) n += k;
endmodule
