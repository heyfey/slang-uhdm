package p;
  class c #(type T = int);
    int v;
    task run();
      T t;
      t.go();
      v = 2;
      v = v + 1;
    endtask
  endclass
endpackage
module top;
endmodule
