// § forInitPathBaseLhs825: an interface-port member as the for-init target
interface ifc; int cnt; endinterface
module top(ifc ip, output int o);
  initial begin o = 0; for (ip.cnt = 0; ip.cnt < 3; ip.cnt++) o++; end
endmodule
module wrap(output int o);
  ifc i();
  top t(.ip(i), .o(o));
endmodule
