interface ifc;
  class c #(type T = int);
    int v;
    task automatic t2(int a);
      T t;
      v = a;
      #1 t.poke(v);
      v = 0;
    endtask
  endclass
endinterface
module top;
  ifc i();
endmodule
