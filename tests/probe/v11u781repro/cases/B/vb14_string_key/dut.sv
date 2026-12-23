package up;
  class hop;
    int aa[string];
    extern task fin();
  endclass
  task hop::fin();
    int s;
    if (aa.size() != 0) begin
      string kk;
      foreach (aa[kk]) begin
        s = s + aa[kk];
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
    h.fin();
    $display(ap::k);
  end
endmodule
