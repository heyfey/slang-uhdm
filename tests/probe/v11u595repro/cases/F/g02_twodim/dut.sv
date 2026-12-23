interface class m;
endclass
module top;
  int m[2][3];
  int n;
  initial foreach (m[i, j]) n += i + j;
endmodule
