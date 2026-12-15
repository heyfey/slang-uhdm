package q;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } qs_t;
  parameter qs_t QA [2] = '{ '{x: 2'd1, y: 2'd2}, '{x: 2'd3, y: 2'd0} };
endpackage
package p;
  parameter int BW = 1;
  parameter int PW = 3;
  typedef struct packed { logic [1:0] sel; logic [BW+PW-1:0] addr; } pa_t;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } fa_t;
  typedef pa_t alias_t;
  typedef struct packed { logic v; pa_t in; } na_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  typedef union packed { logic [5:0] raw; pa_t s; } u_t;
  parameter pa_t    PA [2] = '{ '{sel: 2'd1, addr: 4'd2}, '{sel: 2'd3, addr: 4'd4} };
  parameter fa_t    FA [2] = '{ '{sel: 2'd1, addr: 4'd2}, '{sel: 2'd3, addr: 4'd4} };
  parameter alias_t AA [2] = '{ '{sel: 2'd1, addr: 4'd2}, '{sel: 2'd3, addr: 4'd4} };
  parameter na_t    NA [2] = '{ '{v: 1'b1, in: '{sel: 2'd1, addr: 4'd2}}, '{v: 1'b0, in: '{sel: 2'd3, addr: 4'd4}} };
  parameter e_t     EA [2] = '{E1, E2};
  parameter u_t     UA [2] = '{6'h15, 6'h2a};
  parameter pa_t    P2 [2][2] = '{ '{ '{sel: 2'd0, addr: 4'd1}, '{sel: 2'd1, addr: 4'd2} }, '{ '{sel: 2'd2, addr: 4'd3}, '{sel: 2'd3, addr: 4'd4} } };
  parameter pa_t [1:0] PK = {6'h15, 6'h2a};
  parameter pa_t    SC = '{sel: 2'd2, addr: 4'd9};
endpackage
module rd import p::*; #(parameter pa_t MA [2] = PA) (input logic i, output logic [5:0] o [9], output logic [3:0] f, output logic [6:0] n);
  localparam pa_t LA [2] = '{ '{sel: 2'd0, addr: 4'd7}, '{sel: 2'd1, addr: 4'd8} };
  assign o[0] = PA[i];
  assign o[1] = FA[i];
  assign o[2] = AA[i];
  assign o[3] = {4'b0, EA[i]};
  assign o[4] = UA[i];
  assign o[5] = P2[i][1];
  assign o[6] = PK[i];
  assign o[7] = SC ^ MA[i];
  assign o[8] = LA[i];
  assign f = PA[1].addr ^ q::QA[i] ^ {2'b0, PA[0].sel};
  assign n = NA[i];
endmodule
module dut (input logic i, output logic [5:0] a [9], output logic [5:0] b [9], output logic [3:0] f [2], output logic [6:0] n [2]);
  rd u0 (.i(i), .o(a), .f(f[0]), .n(n[0]));
  rd #(.MA('{ '{sel: 2'd1, addr: 4'd1}, '{sel: 2'd2, addr: 4'd2} })) u1 (.i(i), .o(b), .f(f[1]), .n(n[1]));
endmodule
