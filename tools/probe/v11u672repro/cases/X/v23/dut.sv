interface ifc;
  int q [$];
endinterface
module top(output logic o);
  ifc i();
  initial o = i.q.size[0];
endmodule
