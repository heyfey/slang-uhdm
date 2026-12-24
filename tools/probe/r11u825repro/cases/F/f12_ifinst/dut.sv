// § forInitPathBaseLhs825: a member of a local interface instance as the for-init target
interface ifc; int cnt; endinterface
module top(output int o);
  ifc ip();
  initial begin o = 0; for (ip.cnt = 0; ip.cnt < 3; ip.cnt++) o++; end
endmodule
