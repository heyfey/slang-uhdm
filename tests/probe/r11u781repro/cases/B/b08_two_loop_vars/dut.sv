package up;
  class ph;
  endclass
  class hop;
    extern task fin(int n);
  endclass
  task hop::fin(int n);
    int m[4][4];
    if (n != 0) begin
      int i;
      int j;
      foreach (m[i, j]) begin
        m[i][j] = i + j;
      end
    end
  endtask
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::hop h;
  initial begin
    h = new;
    h.fin(1);
    $display(ap::k);
  end
endmodule
