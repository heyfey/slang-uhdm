module tb_forms (output logic [15:0] o [16], output logic [32:0] w [2], output logic [7:0] b [2]);
  localparam int N = 4;
  function automatic bit [N-1:0][15:0] by_for(int n);
    bit [N-1:0][15:0] list;
    list = '0;
    for (int i = 0; i < N; ++i) list[i] = 16'(n + i);
    return list;
  endfunction
  function automatic bit [N-1:0][15:0] by_case(int n);
    bit [N-1:0][15:0] list;
    list = '0;
    for (int i = 0; i < N; ++i) begin
      case (i)
        0: list[i] = 16'd7;
        1: list[i] = 16'(n);
        default: list[i] = list[i-1] + 16'd1;
      endcase
    end
    return list;
  endfunction
  function automatic bit [N-1:0][15:0] by_early(int n);
    bit [N-1:0][15:0] list;
    list = '0;
    list[0] = 16'd3;
    if (n > 2) return list;
    list[1] = 16'd9;
    return list;
  endfunction
  function automatic bit [N-1:0][15:0] by_part(int n);
    bit [N-1:0][15:0] list;
    list = '0;
    list[1][7:0] = 8'(n);
    list[2][15:8] = 8'hA5;
    return list;
  endfunction
  function automatic bit [N-1:0][15:0] by_whole_last(int n);
    bit [N-1:0][15:0] list;
    list[0] = 16'd1;
    list = {16'd4, 16'd3, 16'd2, 16'(n)};
    return list;
  endfunction
  function automatic bit [N-1:0][15:0] by_nested(int n);
    bit [N-1:0][15:0] list;
    list = by_for(n);
    list[3] = 16'hFFFF;
    return list;
  endfunction
  function automatic bit [1:0][32:0] wide33(int n);
    bit [1:0][32:0] list;
    list = '0;
    list[0] = 33'h1_0000_0000 + 33'(n);
    list[1] = 33'd5;
    return list;
  endfunction
  function automatic bit signed [1:0][7:0] sgn(int n);
    bit signed [1:0][7:0] list;
    list = '0;
    list[0] = -8'sd3;
    list[1] = 8'(n);
    return list;
  endfunction
  localparam bit [N-1:0][15:0] TF = by_for(N);
  localparam bit [N-1:0][15:0] TC = by_case(N);
  localparam bit [N-1:0][15:0] TE = by_early(N);
  localparam bit [N-1:0][15:0] TP = by_part(N);
  localparam bit [N-1:0][15:0] TW = by_whole_last(N);
  localparam bit [N-1:0][15:0] TN = by_nested(N);
  localparam bit [1:0][32:0] T33 = wide33(N);
  localparam bit signed [1:0][7:0] TS = sgn(N);
  assign o[0] = TF[0]; assign o[1] = TF[3];
  assign o[2] = TC[0]; assign o[3] = TC[1]; assign o[4] = TC[3];
  assign o[5] = TE[0]; assign o[6] = TE[1];
  assign o[7] = TP[1]; assign o[8] = TP[2];
  assign o[9] = TW[0]; assign o[10] = TW[3];
  assign o[11] = TN[0]; assign o[12] = TN[3];
  assign o[13] = TF[1] + TF[2];
  assign o[14] = {8'h0, TF[2][7:0]};
  always_comb o[15] = TC[2];
  assign w[0] = T33[0]; assign w[1] = T33[1];
  assign b[0] = TS[0]; assign b[1] = TS[1];
endmodule
module other (output logic [15:0] o [2]);
  localparam int N = 2;
  function automatic bit [N-1:0][15:0] by_for(int n);
    bit [N-1:0][15:0] list;
    list = '0;
    for (int i = 0; i < N; ++i) list[i] = 16'(n * 3 + i);
    return list;
  endfunction
  localparam bit [N-1:0][15:0] TF = by_for(N);
  assign o[0] = TF[0]; assign o[1] = TF[1];
endmodule
module top (output logic [15:0] o0 [16], o1 [16], output logic [32:0] w0 [2], w1 [2], output logic [7:0] b0 [2], b1 [2], output logic [15:0] p [2]);
  tb_forms u0 (.o(o0), .w(w0), .b(b0));
  tb_forms u1 (.o(o1), .w(w1), .b(b1));
  other u2 (.o(p));
endmodule
