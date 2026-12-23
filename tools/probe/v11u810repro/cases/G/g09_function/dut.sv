package pb;
  parameter int N = 3;
  function automatic int f(int x); return x + N; endfunction
endpackage
package pc;
  import pb::f;
  export pb::f;
endpackage
module dut(output int o);
  import pc::f;
  assign o = f(1);
endmodule
