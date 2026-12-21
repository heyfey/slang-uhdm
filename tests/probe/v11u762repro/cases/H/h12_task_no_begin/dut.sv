package p;
  class grid;
    int n[4];
    int total;
    task sum();
      foreach (n[i])
        foreach (n[i])
          total += n[i];
    endtask
  endclass
endpackage
module top;
  p::grid g;
  initial g = new;
endmodule
