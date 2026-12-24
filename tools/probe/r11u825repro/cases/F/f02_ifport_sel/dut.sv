// § forInitPathBaseLhs825: a range select of an interface-port member as the for-init target
interface ifc; logic [3:0] v; endinterface
module top(ifc ip, output int o);
  initial begin o = 0; for (ip.v[1:0] = 0; ip.v[1:0] < 2; ip.v[1:0]++) o++; end
endmodule
module wrap(output int o);
  ifc i();
  top t(.ip(i), .o(o));
endmodule
