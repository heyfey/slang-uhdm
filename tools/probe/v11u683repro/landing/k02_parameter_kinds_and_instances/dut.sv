package p;
  typedef struct packed { logic [2:0] A; logic [2:0] B; } in_t;
  typedef struct packed { in_t S; logic [4:0] Y; int N; } cfg_t;
  localparam cfg_t CFG = '{S: '{A: 3'd1, B: 3'd2}, Y: 5'd1, N: 3};
  localparam cfg_t ALT = '{S: '{A: 3'd4, B: 3'd2}, Y: 5'd7, N: 5};
endpackage
module ch import p::*; #(parameter cfg_t pt = CFG) (input logic a, output logic [5:0] o);
  typedef struct packed { logic [3:0] L; logic [3:0] M; } loc_t;
  localparam loc_t lp = '{L: 4'd3, M: 4'd9};
  for (genvar i = 0; i < 2; i++) begin : g
    if (pt.S.A == 1) begin : nested_member
      assign o[i] = a;
    end else begin : nested_member_no
      assign o[i] = 1'b0;
    end
    if (pt.N == 3) begin : int_member
      assign o[2 + i] = a;
    end else begin : int_member_no
      assign o[2 + i] = 1'b1;
    end
    if (lp.M == 9) begin : local_struct
      assign o[4 + i] = a;
    end else begin : local_struct_no
      assign o[4 + i] = 1'b0;
    end
  end
endmodule
module top(input logic a, output logic [5:0] o0, output logic [5:0] o1);
  ch c0(.a(a), .o(o0));
  ch #(.pt(p::ALT)) c1(.a(a), .o(o1));
endmodule
