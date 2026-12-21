module top;
  int r;
  task t(int x);
  endtask
  initial begin
    int q;
    #10 t(r);
    #10 t(q);
  end
endmodule
