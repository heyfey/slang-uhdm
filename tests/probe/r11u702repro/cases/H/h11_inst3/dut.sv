package pr;
  parameter int N = 4;
endpackage
package pk;
  localparam int unsigned NC = pr::N;
  typedef enum logic [2:0] {Idle = 3'b000, Run = 3'b001} st_e;
  typedef struct packed {
    logic [7:0]         a;
    logic [NC-1:0][15:0] b;
    st_e  [NC-1:0]      c;
  } s_t;
  parameter s_t D = '{a: '0, b: '0, c: {NC{Idle}}};
endpackage
module child import pk::*; (output logic [7:0] o);
  assign o = {6'h0, D.b[0][1:0]};
endmodule
module dut(output logic [7:0] o0, output logic [7:0] o1, output logic [7:0] o2);
  child u0 (.o(o0));
  child u1 (.o(o1));
  child u2 (.o(o2));
endmodule
