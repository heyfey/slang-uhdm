package cp;
  typedef struct packed { int unsigned XLEN; logic FLAG; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd16, FLAG: 1'b1};
  typedef struct packed { logic [7:0] S_SW; logic [7:0] M_SW; } named_t;
endpackage
module child #(parameter type it_t = logic, parameter it_t INT = '0) (output logic [63:0] o);
  assign o = 64'(INT);
endmodule
module child2 #(parameter type it_t = logic, parameter it_t INT = '0) (output logic [63:0] o);
  assign o = ~64'(INT);
endmodule
module ma import cp::*; #(parameter cfg_t Cfg = DefaultCfg) (output logic [63:0] o);
  localparam type T = struct packed { logic [Cfg.XLEN-1:0] S_SW; logic [Cfg.XLEN-1:0] M_SW; };
  localparam T P = '{S_SW: 16'd1, M_SW: 16'd2};
  child #(.it_t(T), .INT(P)) u (.o(o));
endmodule
module mb (output logic [63:0] o);
  localparam type T = struct packed { logic [7:0] S_SW; logic [7:0] M_SW; };
  localparam T P = '{S_SW: 8'd1, M_SW: 8'd2};
  localparam T Q = '{S_SW: 8'd3, M_SW: 8'd4};
  child #(.it_t(T), .INT(Q)) u (.o(o));
endmodule
module mc (output logic [63:0] o);
  localparam type T = struct packed { logic [7:0] S_SW; logic [7:0] M_SW; };
  child #(.it_t(T), .INT('{S_SW: 8'd5, M_SW: 8'd6})) u (.o(o));
endmodule
module md (output logic [63:0] o);
  localparam type T = struct packed { logic [7:0] S_SW; logic [7:0] M_SW; };
  localparam T P = '{S_SW: 8'd1, M_SW: 8'd2};
  T v;
  assign v = P;
  child #(.it_t(T), .INT(P)) u (.o(o));
endmodule
module me (output logic [63:0] o, o2);
  localparam type T = struct packed { logic [7:0] S_SW; logic [7:0] M_SW; };
  localparam T P = '{S_SW: 8'd1, M_SW: 8'd2};
  child #(.it_t(T), .INT(P)) u (.o(o));
  child2 #(.it_t(T), .INT(P)) w (.o(o2));
endmodule
module mf (output logic [63:0] o);
  localparam type T = union packed { logic [15:0] w; logic [1:0][7:0] b; };
  localparam T P = 16'h1234;
  child #(.it_t(T), .INT(P)) u (.o(o));
endmodule
module mg #(parameter type T = struct packed { logic [7:0] S_SW; logic [7:0] M_SW; }) (output logic [63:0] o);
  localparam T P = '{S_SW: 8'd1, M_SW: 8'd2};
  child #(.it_t(T), .INT(P)) u (.o(o));
endmodule
module mh (output logic [63:0] o);
  localparam type T = cp::named_t;
  localparam T P = '{S_SW: 8'd1, M_SW: 8'd2};
  child #(.it_t(T), .INT(P)) u (.o(o));
endmodule
module mi (output logic [63:0] o);
  localparam type T = struct packed { logic [7:0] S_SW; logic [7:0] M_SW; };
  localparam T P = '{S_SW: 8'd1, M_SW: 8'd2};
  logic [15:0] raw;
  assign raw = 16'(T'(16'h0102));
  child #(.it_t(T), .INT(P)) u (.o(o));
endmodule
module mj (output logic [63:0] o);
  localparam type T = struct packed { logic [7:0] S_SW; logic [7:0] M_SW; };
  localparam T P = '{S_SW: 8'd1, M_SW: 8'd2};
  wire [15:0] keep = P;
  child #(.it_t(T)) u (.o(o));
endmodule
module top (output logic [63:0] o [11]);
  ma a (.o(o[0]));
  mb b (.o(o[1]));
  mc c (.o(o[2]));
  md d (.o(o[3]));
  me e (.o(o[4]), .o2(o[5]));
  mf f (.o(o[6]));
  mg g (.o(o[7]));
  mh h (.o(o[8]));
  mi i (.o(o[9]));
  mj j (.o(o[10]));
endmodule
