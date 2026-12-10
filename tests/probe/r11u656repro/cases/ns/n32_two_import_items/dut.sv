package hp;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: '0};
endpackage
package ip;
  import hp::*;
  export hp::*;
endpackage
module child #(parameter logic [31:0] R = '0) ();
endmodule
module top;
  import hp::*;
  import ip::*;
  child #(.R(P)) c ();
endmodule
