// § forInitPathBaseLhs825: an interface-port member as the for-init target inside a function
interface ifc; int cnt; endinterface
module top(ifc ip, output int o);
  function automatic int run(); int n = 0; for (ip.cnt = 0; ip.cnt < 3; ip.cnt++) n++; return n; endfunction
  initial o = run();
endmodule
module wrap(output int o);
  ifc i();
  top t(.ip(i), .o(o));
endmodule
