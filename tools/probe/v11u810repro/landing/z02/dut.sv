package pa;
  parameter int N = 4;
  parameter int T = 2;
  typedef logic [N-1:0] n_t;
endpackage
package pb;
  import pa::*;
  export pa::N;
  parameter int B = N + T;
endpackage
package pc;
  import pb::N;
  export pb::N;
  import pb::B;
  parameter int C = N * 2;
endpackage
package pd;
  import pa::*;
  import pb::*;
  export *::*;
  parameter int D = T + B;
endpackage
module y02 (input logic [3:0] i, output logic [7:0] o, p);
  import pc::*;
  assign o = N + C + i;
  sub s (i, p);
endmodule
module sub import pd::*; (input logic [3:0] i, output logic [7:0] p);
  assign p = D + T + B + i;
endmodule
