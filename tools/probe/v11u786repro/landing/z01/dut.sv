package pk;
  parameter int PP = 6;
  function automatic int cnt(bit [63:0] a);
    int nn;
    nn = 0;
    nn += ((a[1] != 0) ? 1 : 0);
    nn += ((a[2] != 0) ? 1 : 0);
    return nn;
  endfunction
endpackage
module sub #(parameter int P = 4, parameter logic [7:0] S = 8'd4)
            (output logic [31:0] o0, o1, o2, o3, o4, o5);
  import pk::*;
  function automatic int f(bit [63:0] a);
    int nn;
    nn = 0;
    nn += ((a[2] != 0) ? 1 : 0);
    return nn;
  endfunction
  localparam int Q = 4;
  localparam int R = 3'd4;
  assign o0 = f(4);
  assign o1 = f(Q);
  assign o2 = f(R);
  assign o3 = f(S);
  assign o4 = cnt(PP);
  assign o5 = f(P) + f(8'h04);
endmodule
module top (output logic [31:0] a0, a1, a2, a3, a4, a5);
  sub u (.o0(a0), .o1(a1), .o2(a2), .o3(a3), .o4(a4), .o5(a5));
endmodule
