// § forInitPathBaseLhs825: an interface-port member as the for-init target, the loop counted by a local
interface ifc; int v; endinterface
module top(ifc ip, output int o);
  initial begin o = 0; for (ip.v = 0; o < 2; o++) o = o; end
endmodule
module wrap(output int o);
  ifc i();
  top t(.ip(i), .o(o));
endmodule
