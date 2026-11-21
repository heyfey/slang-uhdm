// v11u502 VS: an interface task with body ports, an array local and an init, called from a module.
interface ifc;
  int v;
  task automatic put;
    input int x;
    int arr [2];
    int s = 1;
    arr[s] = x;
    v = arr[1];
  endtask
endinterface
module top;
  ifc i();
  initial i.put(5);
endmodule
