package base_p;
  typedef logic [5:0] w_t;
  localparam w_t K = 6'd9;
  parameter int N = 3;
  parameter int Q = 7;
  function automatic w_t inc(w_t x); return x + 6'd1; endfunction
endpackage
package mid_p;
  import base_p::*;
  import base_p::N;
  export base_p::w_t;
  export base_p::K;
  export base_p::inc;
  localparam w_t K2 = K + 6'd1;
  parameter int M = N + Q;
endpackage
interface bus_if import mid_p::*; ();
  w_t d;
  logic [K2-1:0] s;
endinterface
module leaf import mid_p::*; #(parameter int R = K) (input w_t a, output w_t y);
  assign y = inc(a) ^ K ^ R[5:0];
endmodule
module y01 (input logic [5:0] a, output logic [5:0] y, z, output logic [7:0] m);
  import mid_p::*;
  bus_if b();
  leaf u0 (a, y);
  leaf #(.R(K2)) u1 (a, z);
  assign m = M + K2;
endmodule
