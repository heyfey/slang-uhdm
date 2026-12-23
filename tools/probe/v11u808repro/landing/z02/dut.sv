package p_z;
  import p_m::*;
  parameter int Z = M + 1;
endpackage
package p_m;
  parameter int M = p_a::A * 2;
  typedef logic [p_a::A-1:0] m_t;
endpackage
package p_k;
  parameter int K = 5;
endpackage
package p_a;
  parameter int A = 3;
  function automatic int fa(int x); return x + A; endfunction
endpackage
package p_b;
  import p_z::Z;
  export p_z::Z;
  parameter int B = Z + p_k::K;
endpackage
module y02 import p_b::*; (input p_m::m_t i, output logic [7:0] o);
  assign o = B + p_a::fa(i) + Z;
endmodule
