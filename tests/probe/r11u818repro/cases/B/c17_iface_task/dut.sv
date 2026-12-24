interface ifc;
  logic [7:0] vals [2];
  task automatic t(input int a);
    int vals[$];
    foreach (vals[i]) vals[i] = a;
  endtask
endinterface
module top;
  ifc u();
  initial u.t(1);
endmodule
