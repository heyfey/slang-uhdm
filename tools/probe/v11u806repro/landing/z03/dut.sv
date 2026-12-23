package pa;
  parameter int N = 1;
  parameter int M = 2;
endpackage
package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
package pc;
  import pa::*;
  import pb::N;
  parameter int R = N + M;
  export pb::N;
endpackage
module s1 import pa::*; import pb::N; (output int o);
  assign o = N + M;
endmodule
module s2 import pb::N; import pa::*; (output int o);
  assign o = N + M;
endmodule
module s3 (output int o);
  import pb::*;
  import pa::N;
  import pa::M;
  assign o = N + M + K;
endmodule
module s4 import pc::*; (output int o);
  assign o = N + R;
endmodule
module y03(output int a, b, c0, d);
  s1 u1(a);
  s2 u2(b);
  s3 u3(c0);
  s4 u4(d);
endmodule
