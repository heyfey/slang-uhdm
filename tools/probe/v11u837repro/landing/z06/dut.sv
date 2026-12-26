// $bits of typedef chains, and system calls as the whole right side
package p;
  typedef logic [7:0] byte_t;
  typedef byte_t word_t [4];
  typedef byte_t [3:0] pword_t;
  typedef pword_t alias_t;
  typedef alias_t alias2_t;
  typedef struct packed { byte_t x; pword_t y; } s_t;
  typedef enum logic [2:0] { E0, E1 } e_t;
endpackage
module top #(parameter type T = p::alias_t, parameter int N = 5, parameter real R = 2.5)
            (input logic [15:0] d, output logic [31:0] o0, o1, o2, o3, o4, o5, o6, o7,
             o8, o9, oa, ob, oc, od);
  import p::*;
  typedef word_t local_t;
  localparam int B0 = $bits(alias2_t);
  logic [$bits(pword_t)-1:0] vec;
  assign o0 = $bits(byte_t);
  assign o1 = $bits(word_t);
  assign o2 = $bits(pword_t);
  assign o3 = $bits(alias_t);
  assign o4 = $bits(alias2_t);
  assign o5 = $bits(s_t);
  assign o6 = $bits(e_t);
  assign o7 = $bits(T);
  assign o8 = $bits(local_t);
  assign o9 = $clog2(N);
  assign oa = $rtoi(R);
  assign ob = $countones(d);
  assign oc = $isunknown(d);
  assign od = $size(vec) + B0 + $unsigned(N) + $signed(d);
endmodule
