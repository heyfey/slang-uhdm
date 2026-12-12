package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } in_t;
  parameter in_t P1 = '{a: 4'h3, b: 4'h4};
  parameter in_t PA [2] = '{'{a: 4'h1, b: 4'h2}, '{a: 4'h3, b: 4'h4}};
  localparam in_t LP = '{a: 4'h7, b: 4'h8};
  localparam in_t LA [2] = '{'{a: 4'h5, b: 4'h6}, '{default: '0}};
endpackage
package pq;
  import pk::*;
  parameter in_t QA [2] = PA;
  parameter in_t QN [2] = '{'{a: 4'hc, b: 4'hd}, '{a: 4'he, b: 4'hf}};
  function automatic logic [3:0] qa(logic i); return PA[i].a ^ LA[i].b; endfunction
endpackage
module m_expl (input logic i, output logic [7:0] o0, o1, o2, o3);
  import pk::P1;
  import pk::PA;
  import pk::LP, pk::LA;
  assign o0 = P1; assign o1 = PA[i]; assign o2 = LP; assign o3 = LA[i];
endmodule
module m_qual (input logic i, output logic [7:0] o0, o1, o2, o3);
  assign o0 = pk::P1; assign o1 = pk::PA[i]; assign o2 = pk::LP; assign o3 = pk::LA[i];
endmodule
module m_body (input logic i, output logic [7:0] o0, o1);
  import pk::*;
  localparam in_t MY = P1;
  localparam in_t MYA [2] = PA;
  localparam in_t OWN [2] = '{'{a: 4'h1, b: 4'h1}, '{a: 4'h2, b: 4'h2}};
  assign o0 = MY ^ MYA[i]; assign o1 = OWN[i];
endmodule
module m_pq import pq::*; (input logic i, output logic [7:0] o0, o1, o2, output logic [3:0] o3);
  assign o0 = pk::P1; assign o1 = QA[i]; assign o2 = QN[i]; assign o3 = qa(i);
endmodule
module m_unread import pk::*; (input logic i, output logic o);
  assign o = i;
endmodule
module top (input logic i, output logic [7:0] o [13], output logic [3:0] p, output logic q);
  m_expl u0 (i, o[0], o[1], o[2], o[3]);
  m_qual u1 (i, o[4], o[5], o[6], o[7]);
  m_body u2 (i, o[8], o[9]);
  m_pq u3 (i, o[10], o[11], o[12], p);
  m_unread u4 (i, q);
endmodule
