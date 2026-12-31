class K;
  int q, w;
  extern task t();
endclass
task K::t();
  w = 0;
  begin
    int k = 1;
    w = k;
  end
endtask
module top;
  K k;
  initial begin k = new; k.t(); end
endmodule
